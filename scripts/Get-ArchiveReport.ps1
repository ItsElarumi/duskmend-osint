# Read-only archive report generator
# Usage: .\Get-ArchiveReport.ps1 -ArchivePath "C:\path\build.zip"
# Does not extract or execute archive contents.

[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Leaf })]
    [string]$ArchivePath,
    [string]$OutputDirectory = (Get-Location).Path
)

$ErrorActionPreference = 'Stop'
$resolved = (Resolve-Path -LiteralPath $ArchivePath).Path
New-Item -ItemType Directory -Force -Path $OutputDirectory | Out-Null

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$file = Get-Item -LiteralPath $resolved
$archiveHash = (Get-FileHash -LiteralPath $resolved -Algorithm SHA256).Hash
$zip = [System.IO.Compression.ZipFile]::OpenRead($resolved)

try {
    $rows = foreach ($entry in $zip.Entries) {
        $readStatus = 'DIRECTORY'
        $entryHash = $null
        if (-not [string]::IsNullOrEmpty($entry.Name)) {
            $stream = $entry.Open()
            $sha = [System.Security.Cryptography.SHA256]::Create()
            try {
                $entryDigest = $sha.ComputeHash($stream)
                $entryHash = ([BitConverter]::ToString($entryDigest)).Replace('-', '')
                $readStatus = 'READ_OK'
            }
            finally {
                $sha.Dispose()
                $stream.Dispose()
            }
        }

        [pscustomobject]@{
            Path = $entry.FullName
            CompressedBytes = [int64]$entry.CompressedLength
            UncompressedBytes = [int64]$entry.Length
            LastWriteTime = $entry.LastWriteTime.ToString('o')
            ReadStatus = $readStatus
            EntrySHA256 = $entryHash
        }
    }

    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $base = Join-Path $OutputDirectory "archive-report-$stamp"
    $rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$base.csv"

    $summary = [pscustomobject]@{
        GeneratedUtc = (Get-Date).ToUniversalTime().ToString('o')
        ArchivePath = $resolved
        ArchiveBytes = [int64]$file.Length
        ArchiveSHA256 = $archiveHash
        EntryCount = @($rows).Count
        TotalUncompressedBytes = [int64](($rows | Measure-Object -Property UncompressedBytes -Sum).Sum)
        AllFileEntriesRead = (@($rows | Where-Object { $_.ReadStatus -eq 'READ_OK' }).Count -eq @($rows | Where-Object { $_.ReadStatus -ne 'DIRECTORY' }).Count)
        Entries = @($rows)
    }
    $summary | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath "$base.json" -Encoding UTF8

    Write-Host "Report complete (archive was not extracted or executed)." -ForegroundColor Green
    Write-Host "SHA-256: $archiveHash"
    Write-Host "Entries: $(@($rows).Count)"
    Write-Host "CSV: $base.csv"
    Write-Host "JSON: $base.json"
}
finally {
    $zip.Dispose()
}
