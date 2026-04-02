$json = Get-Content -Path ".\replacements.json" -Encoding UTF8 -Raw | ConvertFrom-Json
$files = @("index.html", "products.html", "team.html", "quality.html")
foreach ($file in $files) {
    if (Test-Path $file) {
        $content = [System.IO.File]::ReadAllText((Resolve-Path $file).Path, [System.Text.Encoding]::UTF8)
        foreach ($prop in $json.psobject.properties) {
            $content = $content.Replace($prop.Name, $prop.Value)
        }
        [System.IO.File]::WriteAllText((Resolve-Path $file).Path, $content, [System.Text.Encoding]::UTF8)
    }
}
Write-Host "Done applying fixes!"
