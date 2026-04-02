$files = Get-ChildItem -Filter *.html
foreach ($file in $files) {
    # Read the file content
    $content = Get-Content -Path $file.FullName -Raw

    # Replace 1.2s transition with 1.6s
    $content = $content.Replace("1.2s cubic-bezier(0.77, 0, 0.175, 1)", "1.6s cubic-bezier(0.83, 0, 0.17, 1)")

    # Replace shield timeout 1200 with 1600
    $content = $content.Replace("setTimeout(() => shield.remove(), 1200)", "setTimeout(() => shield.remove(), 1600)")

    # Replace link jump 900 with 1500
    $content = $content.Replace("setTimeout(() => { window.location.href = target.href; }, 900)", "setTimeout(() => { window.location.href = target.href; }, 1500)")

    # Replace scale pop 0.98 to 0.95
    $content = $content.Replace("transform: ``scale(${overlayState === 'idle' ? 1 : 0.98})``", "transform: ``scale(${overlayState === 'idle' ? 1 : 0.95})``")
    
    # Actually wait, JS template strings use backticks, let's fix that string
    $content = $content.Replace("scale(`${overlayState === 'idle' ? 1 : 0.98}`)", "scale(`${overlayState === 'idle' ? 1 : 0.95}`)")
    $content = $content.Replace("0.98", "0.95")

    # Write content back
    [IO.File]::WriteAllText($file.FullName, $content, [System.Text.Encoding]::UTF8)
}
Write-Host "Done"
