# Enter the path where you want to search.
$folderPath = ''

# List files with extensions, folders with a trailing '/', each in single quotes, separated by commas.
# Example: 'readme.txt', 'data.csv', 'images/'
$fileNames = ''

# What to search for: 'Z' for ZIP files, 'F' for folders.
$mode = 'Z'

# NOTE: The top level must contain ONLY the files and folders
# listed above, no fewer and no more.

if ($mode -notin 'Z', 'F') { throw "Set `$mode to 'Z' or 'F'." }

Add-Type -AssemblyName System.IO.Compression.FileSystem
Add-Type -AssemblyName Microsoft.VisualBasic

$expected = ($fileNames | Sort-Object) -join '|'

if ($mode -eq 'Z') { $items = Get-ChildItem -LiteralPath $folderPath -Filter *.zip -File }
else               { $items = Get-ChildItem -LiteralPath $folderPath -Directory }

$found = @($items | Where-Object {
    $item = $_
    $zip = $null
    try {
        if ($mode -eq 'Z') {
            $zip = [System.IO.Compression.ZipFile]::OpenRead($item.FullName)
            $top = $zip.Entries.FullName |
                ForEach-Object { $_.Replace('\','/') -replace '^([^/]+/?).*', '$1' }
        }
        else {
            $top = Get-ChildItem -LiteralPath $item.FullName -Force -ErrorAction Stop |
                ForEach-Object { if ($_.PSIsContainer) { "$($_.Name)/" } else { $_.Name } }
        }
        (($top | Sort-Object -Unique) -join '|') -eq $expected
    }
    catch { Write-Warning "Could not read $($item.Name): $_" }
    finally { if ($zip) { $zip.Dispose() } }
} | Sort-Object Name)

"Found: $($found.Count)"
$found.Name | Sort-Object

if ($found.Count -gt 0 -and (Read-Host "Move them to the Recycle Bin? (Y/N)") -eq 'Y') {
    foreach ($f in $found) {
        if ($mode -eq 'Z') {
            [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile(
                $f.FullName, 'OnlyErrorDialogs', 'SendToRecycleBin')
        }
        else {
            [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteDirectory(
                $f.FullName, 'OnlyErrorDialogs', 'SendToRecycleBin')
        }
    }
    "Done."
}