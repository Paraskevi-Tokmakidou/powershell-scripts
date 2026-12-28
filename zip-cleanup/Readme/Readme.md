# zip-cleanup

Finds ZIP files that contain only x folders with given names and moves them to the Recycle Bin.

## Files
- `Find-ZipByFolder.ps1`: searches a path and lists how many matching ZIP files were found, and which ones.
- `Remove-FoundZip.ps1`: moves them to the Recycle Bin after confirmation.

## Requirements
Windows with PowerShell.
