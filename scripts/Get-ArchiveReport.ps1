# Read-only archive report generator.
# Streams ZIP entries for hashing; never extracts or executes archive contents.
# Usage:
# .\Get-ArchiveReport.ps1 -ArchivePath "C:\path\build.zip"

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Leaf })]
    [string]$ArchivePath,

    [string]$OutputDirectory = (Get-Location).Path,

    [ValidateRange(1, 100000)]
    [int]$MaxEntries = 10000,

    [ValidateRange(1, 10737418240)]
    [long]$MaxTotalUncompressedBytes = 1073741824
)

$ErrorActionPreference = 'Stop'

$resolvedArchive = (Resolve-Path -LiteralPath $ArchivePath).Path
$archiveFile = Get-Item -LiteralPath $resolvedArchive
$outputFullPath = [IO.Path]::GetFullPath($OutputDirectory)

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$zip = $null
$tempCsv = $null
$tempJson = $null
$finalCsv = $null
$finalJson = $null
$csvPublished = $false
$publicationComplete = $false

try {
    # Hash before inspection. A second hash after closing the ZIP detects
    # changes made between these two observations.
    $archiveHashBefore = (Get-FileHash -LiteralPath $resolvedArchive -Algorithm SHA256).Hash

    $zip = [System.IO.Compression.ZipFile]::OpenRead($resolvedArchive)

    if ($zip.Entries.Count -gt $MaxEntries) {
        throw "Archive exceeds the configured entry limit."
    }

    # Metadata preflight: reject archives whose declared size already
    # exceeds the configured aggregate limit.
    [long]$declaredTotalUncompressed = 0

    foreach ($entry in $zip.Entries) {
        if ($entry.Length -lt 0 -or
            $entry.Length -gt ($MaxTotalUncompressedBytes - $declaredTotalUncompressed)) {
            throw "Archive exceeds the configured declared uncompressed-size limit."
        }

        $declaredTotalUncompressed += [long]$entry.Length
    }

    $rows = [System.Collections.Generic.List[object]]::new()
    [long]$actualTotalUncompressed = 0

    foreach ($entry in $zip.Entries) {
        $readStatus = 'DIRECTORY'
        $entryHash = $null
        $errorType = $null
        [long]$entryBytesRead = 0

        if (-not [string]::IsNullOrEmpty($entry.Name)) {
            $readStatus = 'READ_FAILED'
            $stream = $null
            $sha = $null
            $limitExceeded = $false

            try {
                $stream = $entry.Open()
                $sha = [System.Security.Cryptography.SHA256]::Create()
                [byte[]]$buffer = New-Object byte[] 81920

                while ($true) {
                    $remainingBytes = [long]$MaxTotalUncompressedBytes -
                        [long]$actualTotalUncompressed

                    if ($remainingBytes -le 0) {
                        # One-byte probe detects excess without reading another
                        # full buffer beyond the configured limit.
                        $extraByte = $stream.ReadByte()

                        if ($extraByte -ne -1) {
                            $limitExceeded = $true
                            throw "Archive exceeded the configured actual uncompressed-byte limit."
                        }

                        break
                    }

                    $readLimit = [int][Math]::Min(
                        [long]$buffer.Length,
                        $remainingBytes
                    )

                    $bytesRead = $stream.Read($buffer, 0, $readLimit)

                    if ($bytesRead -eq 0) {
                        break
                    }

                    $entryBytesRead += [long]$bytesRead
                    $actualTotalUncompressed += [long]$bytesRead

                    $null = $sha.TransformBlock(
                        $buffer,
                        0,
                        $bytesRead,
                        $buffer,
                        0
                    )
                }

                $null = $sha.TransformFinalBlock([byte[]]@(), 0, 0)

                if ($entryBytesRead -ne [long]$entry.Length) {
                    throw "Actual entry byte count differs from the declared entry length."
                }

                $entryHash = ([BitConverter]::ToString($sha.Hash)).Replace('-', '')
                $readStatus = 'READ_OK'
            }
            catch {
                if ($limitExceeded) {
                    throw
                }

                $readStatus = 'READ_FAILED'
                $errorType = $_.Exception.GetType().FullName
            }
            finally {
                if ($null -ne $sha) {
                    $sha.Dispose()
                }

                if ($null -ne $stream) {
                    $stream.Dispose()
                }
            }
        }

        $rows.Add([PSCustomObject]@{
            Path = $entry.FullName
            CompressedBytes = [long]$entry.CompressedLength
            UncompressedBytes = [long]$entry.Length
            ActualBytesRead = $entryBytesRead
            LastWriteTime = $entry.LastWriteTime.ToString('o')
            ReadStatus = $readStatus
            EntrySHA256 = $entryHash
            ReadErrorType = $errorType
        })
    }

    # Close the archive before the second hash observation.
    $zip.Dispose()
    $zip = $null

    $archiveHashAfter = (Get-FileHash -LiteralPath $resolvedArchive -Algorithm SHA256).Hash

    if ($archiveHashBefore -ne $archiveHashAfter) {
        throw "Archive changed during inspection. No report will be published."
    }

    # Refresh metadata after the stability comparison.
    $archiveFile = Get-Item -LiteralPath $resolvedArchive

    # Do not create the output directory until inspection and stability
    # verification have succeeded.
    New-Item -ItemType Directory -Force -Path $outputFullPath | Out-Null

    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss-fff'
    $suffix = [guid]::NewGuid().ToString('N').Substring(0, 8)
    $base = Join-Path $outputFullPath "archive-report-$stamp-$suffix"

    $finalCsv = "$base.csv"
    $finalJson = "$base.json"
    $tempCsv = "$base.tmp.csv"
    $tempJson = "$base.tmp.json"

    if ((Test-Path -LiteralPath $finalCsv) -or
        (Test-Path -LiteralPath $finalJson) -or
        (Test-Path -LiteralPath $tempCsv) -or
        (Test-Path -LiteralPath $tempJson)) {
        throw "Output collision detected. No existing output will be overwritten."
    }

    $fileEntries = @($rows | Where-Object { $_.ReadStatus -ne 'DIRECTORY' })
    $successfulReads = @($fileEntries | Where-Object { $_.ReadStatus -eq 'READ_OK' }).Count

    $rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath $tempCsv

    $summary = [PSCustomObject]@{
        GeneratedUtc = (Get-Date).ToUniversalTime().ToString('o')
        ArchiveFileName = $archiveFile.Name
        ArchiveBytes = [long]$archiveFile.Length
        ArchiveSHA256 = $archiveHashBefore
        EntryCount = $rows.Count
        FileEntryCount = $fileEntries.Count
        DirectoryEntryCount = @($rows | Where-Object { $_.ReadStatus -eq 'DIRECTORY' }).Count
        TotalUncompressedBytes = $declaredTotalUncompressed
        ActualUncompressedBytesRead = $actualTotalUncompressed
        SuccessfulFileReads = $successfulReads
        FailedFileReads = $fileEntries.Count - $successfulReads
        AllFileEntriesRead = ($successfulReads -eq $fileEntries.Count)
        ReadResultMeaning = 'READ_OK means the entry stream was read to completion and its byte count matched the declared length; it is not a safety, authenticity, or application-validity verdict.'
        ArchiveStabilityMeaning = 'The archive SHA-256 was compared before and after inspection. This detects a changed hash between those observations but is not a guarantee against every concurrent modification.'
        Entries = @($rows.ToArray())
    }

    $summary | ConvertTo-Json -Depth 6 |
        Set-Content -LiteralPath $tempJson -Encoding UTF8

    if ((Test-Path -LiteralPath $finalCsv) -or
        (Test-Path -LiteralPath $finalJson)) {
        throw "Final output already exists. Refusing to overwrite."
    }

    [IO.File]::Move($tempCsv, $finalCsv)
    $tempCsv = $null
    $csvPublished = $true

    [IO.File]::Move($tempJson, $finalJson)
    $tempJson = $null

    $publicationComplete = $true

    Write-Host "Report complete. Archive was not extracted or executed." -ForegroundColor Green
    Write-Host "Archive filename: $($archiveFile.Name)"
    Write-Host "SHA-256: $archiveHashBefore"
    Write-Host "Entries: $($rows.Count)"
    Write-Host "Declared uncompressed bytes: $declaredTotalUncompressed"
    Write-Host "Actual bytes read: $actualTotalUncompressed"
    Write-Host "Successful file reads: $successfulReads"
    Write-Host "Failed file reads: $($fileEntries.Count - $successfulReads)"
    Write-Host "CSV: $finalCsv"
    Write-Host "JSON: $finalJson"
}
finally {
    if ($null -ne $zip) {
        $zip.Dispose()
    }

    if ($tempCsv -and (Test-Path -LiteralPath $tempCsv)) {
        Remove-Item -LiteralPath $tempCsv -Force -ErrorAction SilentlyContinue
    }

    if ($tempJson -and (Test-Path -LiteralPath $tempJson)) {
        Remove-Item -LiteralPath $tempJson -Force -ErrorAction SilentlyContinue
    }

    # If CSV publication succeeded but JSON publication failed, remove
    # only the CSV created by this run.
    if (-not $publicationComplete -and
        $csvPublished -and
        $finalCsv -and
        (Test-Path -LiteralPath $finalCsv)) {
        try {
            Remove-Item -LiteralPath $finalCsv -Force -ErrorAction Stop
        }
        catch {
            Write-Warning "Could not remove partially published CSV: $finalCsv"
        }
    }
}