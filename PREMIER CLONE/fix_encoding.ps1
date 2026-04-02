$files = Get-ChildItem -Filter *.html

foreach ($file in $files) {
    # Read as UTF8 so we don't cause any NEW corruptions
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8

    # Apostrophes & Quotes
    $content = $content.Replace("Ã¢â‚¬â„¢", "'")
    $content = $content.Replace("â€™", "'")
    $content = $content.Replace("Ã¢â‚¬â€ ", "—")
    $content = $content.Replace("â€”", "—")
    
    # Emojis (Double Corrupted in Services)
    $content = $content.Replace("Ã°Å¸Å’Â±", "🌱")
    $content = $content.Replace("Ã°Å¸â€œÂ¦", "📦")
    $content = $content.Replace("Ã°Å¸â€â€ž", "🔄")
    $content = $content.Replace("Ã°Å¸Å¡â€º", "🚛")

    # Emojis (Single Corrupted everywhere else)
    $content = $content.Replace("ðŸŒ±", "🌱")
    $content = $content.Replace("ðŸ“¦", "📦")
    $content = $content.Replace("ðŸš›", "🚛")
    $content = $content.Replace("ðŸ…", "🏅")
    $content = $content.Replace("ðŸ¥•", "🥕")
    
    # Check for other common ones just in case
    $content = $content.Replace("â€œ", "`"")
    $content = $content.Replace("â€", "`"")
    
    # Location pins and phones
    $content = $content.Replace("ðŸ“ ", "📍")
    $content = $content.Replace("ðŸ“ž", "📞")

    # Write back carefully as true UTF8 without BOM (Powershell 7 default or standard utf8)
    # To ensure no BOM in PS 5.1 doing it this way:
    $utf8NoBom = New-Object System.Text.UTF8Encoding $False
    [System.IO.File]::WriteAllText($file.FullName, $content, $utf8NoBom)
}

Write-Host "Encoding fixed."
