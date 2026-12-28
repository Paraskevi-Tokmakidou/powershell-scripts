# zip-cleanup

Finds ZIP files whose top level contains exactly the listed folders
and, after confirmation, moves them to the Recycle Bin.

## Usage
1. Edit `$folderPath` and `$folderNames` at the top of the script.
2. Run `.\Find-ZipByFolder.ps1`
3. Review the list and type `Y` to move the files to the Recycle Bin.

## Notes
- The ZIP must contain only the listed folders at the top level.
- Unreadable ZIP files are skipped with a warning.

## Requirements
Windows with PowerShell.