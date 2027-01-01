$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$folders = @('zbrojownia', 'galeria', 'szkolenia')
$exts = @('.jpg', '.jpeg', '.png', '.webp', '.gif')
$manifest = [ordered]@{}

foreach ($folder in $folders) {
    $dir = Join-Path $root $folder
    if (Test-Path $dir) {
        $files = Get-ChildItem -Path $dir -File |
            Where-Object { $exts -contains $_.Extension.ToLower() } |
            Sort-Object Name |
            ForEach-Object { "$folder/$($_.Name)" }
        $manifest[$folder] = @($files)
    } else {
        $manifest[$folder] = @()
    }
}

$json = $manifest | ConvertTo-Json -Depth 3
$outPath = Join-Path $root 'media.json'
Set-Content -Path $outPath -Value $json -Encoding UTF8
Write-Host "Zaktualizowano media.json"