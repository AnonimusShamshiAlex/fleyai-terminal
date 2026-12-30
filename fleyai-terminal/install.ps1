# Ultron AI / fley - installer for Windows (PowerShell).
# One command:  irm https://raw.githubusercontent.com/AnonimusShamshiAlex/fleyai-terminal/main/install.ps1 | iex
$ErrorActionPreference = 'Stop'
$url = if ($env:FLEY_EXE_URL) { $env:FLEY_EXE_URL } else { 'https://github.com/AnonimusShamshiAlex/fleyai-terminal/releases/latest/download/fleyai.exe' }
$dir = Join-Path $env:LOCALAPPDATA 'fleyai\bin'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$local = if ($PSScriptRoot) { Join-Path $PSScriptRoot 'fleyai.exe' } else { '' }
if ($local -and (Test-Path $local)) { Copy-Item $local "$dir\fleyai.exe" -Force }
else { Invoke-WebRequest $url -OutFile "$dir\fleyai.exe" }
Unblock-File "$dir\fleyai.exe" -ErrorAction SilentlyContinue   # снимает метку "скачано из интернета", окно SmartScreen не появится
$p = [Environment]::GetEnvironmentVariable('Path', 'User')
if (($p -split ';') -notcontains $dir) { [Environment]::SetEnvironmentVariable('Path', "$p;$dir", 'User') }
Remove-Item "$env:LOCALAPPDATA\fley\bin\fley.exe" -ErrorAction SilentlyContinue
& "$dir\fleyai.exe" setup
Write-Host "Done! Open a NEW window and type:  fleyai"
