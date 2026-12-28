Add-Type -AssemblyName System.IO.Compression.FileSystem
$found = Get-ChildItem "D:\1" -Filter *.zip | Where-Object {
    $zip = [System.IO.Compression.ZipFile]::OpenRead($_.FullName)
    $top = $zip.Entries.FullName | ForEach-Object { $_ -replace '^([^\\/]+[\\/]?).*', '$1' } | Sort-Object -Unique
    $zip.Dispose()
    ($top -join '|').Replace('\','/') -eq 'folderName1/|folderName2/|folderName3/'
}

"Found: $(@($found).Count) zip files"
$found.Name
