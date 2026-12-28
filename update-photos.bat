@echo off
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$dir = Join-Path (Get-Location) 'Photo'; if (-not (Test-Path -LiteralPath $dir)) { Write-Host 'Photo folder not found!' -ForegroundColor Red; exit 1 }; $exts = @('.jpg','.jpeg','.png','.webp','.gif'); $files = @(Get-ChildItem -LiteralPath $dir -File | Where-Object { $exts -contains $_.Extension.ToLower() } | Sort-Object Name | ForEach-Object { $_.Name }); $json = if ($files.Count -eq 0) { '[]' } else { ConvertTo-Json -InputObject $files -Compress }; $out = Join-Path $dir 'list.json'; [System.IO.File]::WriteAllText($out, $json, (New-Object System.Text.UTF8Encoding($false))); Write-Host ('Updated Photo\list.json with ' + $files.Count + ' photo(s):') -ForegroundColor Green; $files | ForEach-Object { Write-Host ('  - ' + $_) }"
echo.
pause
