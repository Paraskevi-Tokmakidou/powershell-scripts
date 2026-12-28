# zip-cleanup

Finds ZIP files or folders whose top level contains exactly the
listed folders and, after confirmation, moves them to the Recycle Bin.

## Usage
1. Edit the variables at the top of the script:
   - `$folderPath`: the path to search.
   - `$folderNames`: the folder names that must exist, e.g. `'docs', 'images'`.
   - `$mode`: `'Z'` for ZIP files, `'F'` for folders.
2. Run `.\Find-ZipByFolder.ps1`
3. Review the list and type `Y` to move the items to the Recycle Bin.

## Notes
- The top level must contain only the listed folders, no fewer and no more, and no loose files.
- Only items directly inside `$folderPath` are checked.
- Unreadable items are skipped with a warning.

## Requirements
Windows with PowerShell.