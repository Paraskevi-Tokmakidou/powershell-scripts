# Enter the path where you want to search for ZIP files.
$folderPath = ''

# List the folder names here, each in single quotes and
# separated by commas. Example: 'docs', 'images', 'logs'
$folderNames = ''

# NOTE: The top level of the ZIP must contain ONLY the folders
# listed above, no fewer and no more. Loose files are not
# allowed there either. The contents of the folders are not checked.

Add-Type -AssemblyName System.IO.Compression.FileSystem
Add-Type -AssemblyName Microsoft.VisualBasic

$expected = ($folderNames | ForEach-Object { "$_/" } | Sort-Object) -join '|'

$found = @(Get-ChildItem -LiteralPath $folderPath -Filter *.zip -File | Where-Object {
    $file = $_
    $zip = $null
    try {
        $zip = [System.IO.Compression.ZipFile]::OpenRead($file.FullName)
        $top = $zip.Entries.FullName |
            ForEach-Object { $_.Replace('\','/') -replace '^([^/]+/?).*', '$1' } |
            Sort-Object -Unique
        ($top -join '|') -eq $expected
    }
    catch {
        Write-Warning "Could not read $($file.Name): $_"
    }
    finally {
        if ($zip) { $zip.Dispose() }
    }
})

"Found: $($found.Count) zip files"
$found.Name | Sort-Object

if ($found.Count -gt 0) {
    $answer = Read-Host "Move them to the Recycle Bin? (Y/N)"
    if ($answer -eq 'Y') {
        foreach ($f in $found) {
            [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile(
                $f.FullName, 'OnlyErrorDialogs', 'SendToRecycleBin')
        }
        "Done."
    }
}