# files-cleanup
Finds ZIP files or folders whose top level contains exactly the
listed files and folders and, after confirmation, moves them to
the Recycle Bin.

## Usage
1. Edit the variables at the top of the script:
   - `$folderPath`: the path to search.
   - `$fileNames`: files with extensions, folders with a trailing `/`,
     e.g. `'readme.txt', 'data.csv', 'images/'`
   - `$mode`: `'Z'` for ZIP files, `'F'` for folders.
2. Run `.\Clear-ByFolderStructure.ps1`
3. Review the list and type `Y` to move the items to the Recycle Bin.

## Notes
- The top level must contain only the listed items, no fewer and no more.
- The contents of subfolders are not checked.
- Only items directly inside `$folderPath` are checked.
- Unreadable items are skipped with a warning.

## Requirements
Windows with PowerShell.