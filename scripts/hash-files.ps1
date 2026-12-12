# Read-only SHA-256 file inventory generator.
# Input files are read but never modified or executed.
# Output CSV contains relative paths, not absolute local paths.
# Reparse points are skipped before directory traversal.

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Path,

    [string]$Output = ".\hash-inventory.csv"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $Path -PathType Any)) {
    throw "Input path does not exist."
}

$inputItem = Get-Item -LiteralPath (Resolve-Path -LiteralPath $Path).Path -Force

if ($inputItem.Attributes -band [IO.FileAttributes]::ReparsePoint) {
    throw "Reparse-point input is not supported."
}

if ($inputItem.PSIsContainer) {
    $basePath = $inputItem.FullName.TrimEnd([char[]]@('\', '/'))
    $files = [System.Collections.Generic.List[object]]::new()
    $pending = [System.Collections.Generic.Stack[string]]::new()
    $pending.Push($inputItem.FullName)

    while ($pending.Count -gt 0) {
        $currentDirectory = $pending.Pop()

        foreach ($entryPath in [IO.Directory]::EnumerateFileSystemEntries($currentDirectory)) {
            $entry = Get-Item -LiteralPath $entryPath -Force

            if ($entry.Attributes -band [IO.FileAttributes]::ReparsePoint) {
                continue
            }

            if ($entry.PSIsContainer) {
                $pending.Push($entry.FullName)
            }
            else {
                $files.Add($entry)
            }
        }
    }
}
else {
    $basePath = $inputItem.DirectoryName.TrimEnd([char[]]@('\', '/'))
    $files = [System.Collections.Generic.List[object]]::new()
    $files.Add($inputItem)
}

$outputFullPath = [IO.Path]::GetFullPath($Output)
$outputDirectory = [IO.Path]::GetDirectoryName($outputFullPath)

if ([string]::IsNullOrWhiteSpace($outputDirectory)) {
    throw "Could not resolve output directory."
}

if ($inputItem.PSIsContainer) {
    $inputPrefix = $basePath.TrimEnd([char[]]@('\', '/')) +
        [IO.Path]::DirectorySeparatorChar

    if ($outputFullPath.StartsWith(
        $inputPrefix,
        [StringComparison]::OrdinalIgnoreCase
    )) {
        throw "Output must be outside the directory being inventoried."
    }
}

if (Test-Path -LiteralPath $outputFullPath) {
    throw "Output already exists. Refusing to overwrite it."
}

foreach ($fileItem in $files) {
    if ([string]::Equals(
        $fileItem.FullName,
        $outputFullPath,
        [StringComparison]::OrdinalIgnoreCase
    )) {
        throw "Output path matches an input file. Refusing to continue."
    }
}

New-Item -ItemType Directory -Force -Path $outputDirectory | Out-Null

$prefix = $basePath + [IO.Path]::DirectorySeparatorChar
$results = [System.Collections.Generic.List[object]]::new()

foreach ($fileItem in $files) {
    $hash = Get-FileHash -LiteralPath $fileItem.FullName -Algorithm SHA256
    $relativePath = $fileItem.FullName

    if ($relativePath.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) {
        $relativePath = $relativePath.Substring($prefix.Length)
    }
    else {
        $relativePath = $fileItem.Name
    }

    $results.Add([PSCustomObject]@{
        FileName = $fileItem.Name
        RelativePath = $relativePath
        SizeBytes = [long]$fileItem.Length
        SHA256 = $hash.Hash
        Algorithm = "SHA256"
    })
}

$tempOutput = Join-Path $outputDirectory (
    "hash-inventory-" + [guid]::NewGuid().ToString('N') + ".tmp"
)

try {
    $results | Export-Csv -LiteralPath $tempOutput -NoTypeInformation -Encoding UTF8

    if (Test-Path -LiteralPath $outputFullPath) {
        throw "Output appeared during processing. Refusing to overwrite it."
    }

    [IO.File]::Move($tempOutput, $outputFullPath)
    $tempOutput = $null
}
finally {
    if ($tempOutput -and (Test-Path -LiteralPath $tempOutput)) {
        Remove-Item -LiteralPath $tempOutput -Force
    }
}

Write-Host "ELARUMI // HASH INVENTORY COMPLETE" -ForegroundColor Cyan
Write-Host "Files hashed: $($results.Count)"
Write-Host "Output: $outputFullPath"
Write-Host "CSV contains relative paths, not absolute local paths."
Write-Host "Input files were not modified or executed."