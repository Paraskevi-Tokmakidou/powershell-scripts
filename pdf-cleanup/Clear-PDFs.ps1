# Enter the path to search (subfolders are included).
$folderPath = ""

$bad = foreach ($pdf in Get-ChildItem -LiteralPath $folderPath -Filter *.pdf -File) {
    $reason = $null
    $fs = $null
    try {
        $fs = [System.IO.File]::OpenRead($pdf.FullName)
        if ($fs.Length -eq 0) { $reason = 'Empty file' }
        else {
            $len = [int][Math]::Min(1024, $fs.Length)
            $buf = New-Object byte[] $len

            $n = $fs.Read($buf, 0, $len)
            $head = [System.Text.Encoding]::ASCII.GetString($buf, 0, $n)

            [void]$fs.Seek(-$len, 'End')
            $n = $fs.Read($buf, 0, $len)
            $tail = [System.Text.Encoding]::ASCII.GetString($buf, 0, $n)

            if     ($head -notmatch '%PDF-') { $reason = 'Missing PDF header' }
            elseif ($tail -notmatch '%%EOF') { $reason = 'Missing end marker (possibly truncated)' }
        }
    }
    catch { $reason = "Cannot read: $($_.Exception.Message)" }
    finally { if ($fs) { $fs.Dispose() } }

    if ($reason) {
        [pscustomobject]@{ Name = $pdf.Name; Reason = $reason; Path = $pdf.FullName }
    }
}

$bad = @($bad | Sort-Object Name)
"Found: $($bad.Count) suspicious PDF files"
$bad | Format-Table -AutoSize -Wrap

if ($bad.Count -gt 0) {
    $answer = Read-Host "Move these $($bad.Count) files to the Recycle Bin? (Y/N)"
    if ($answer -eq 'Y') {
        Add-Type -AssemblyName Microsoft.VisualBasic
        foreach ($item in $bad) {
            try {
                [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile(
                    $item.Path, 'OnlyErrorDialogs', 'SendToRecycleBin')
            }
            catch { Write-Warning "Could not move $($item.Name): $_" }
        }
        "Done."
    }
    else { "Nothing was moved." }
}