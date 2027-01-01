# Suspicious PDF Check

A PowerShell script (Windows) that finds possibly corrupted PDFs in a folder (subfolders are not included) and offers to move them to the Recycle Bin.

## Checks
- Empty file
- Missing `%PDF-` near the start
- Missing `%%EOF` near the end (possibly truncated)
- File cannot be read

## Usage
Set the folder at the top of the script:

```powershell
$folderPath = 'C:\Path\To\PDFs'
```

Run:

```powershell
.\Find-BadPdf.ps1
```

Press `Y` to move the files, or anything else to cancel.

## Warnings
- Review the list before confirming.
- On network or removable drives, deletion may be **permanent**.
- The check is only a heuristic: it does not guarantee that a PDF is healthy or corrupted.