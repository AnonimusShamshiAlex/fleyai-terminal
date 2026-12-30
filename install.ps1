# fleyai - installer for Windows (PowerShell).
# One command:  irm https://raw.githubusercontent.com/AnonimusShamshiAlex/fleyai-terminal/main/install.ps1 | iex
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch {}

$repo = 'AnonimusShamshiAlex/fleyai-terminal'
$urls = @()
if ($env:FLEY_EXE_URL) { $urls += $env:FLEY_EXE_URL }
$urls += "https://raw.githubusercontent.com/$repo/main/fleyai.exe"
$urls += "https://github.com/$repo/releases/latest/download/fleyai.exe"

$dir = Join-Path $env:LOCALAPPDATA 'fleyai\bin'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$exe = Join-Path $dir 'fleyai.exe'
Get-Process fleyai -ErrorAction SilentlyContinue | Stop-Process -Force   # a running fleyai.exe cannot be overwritten
Start-Sleep -Milliseconds 400
$tmp = "$exe.new"
$local = if ($PSScriptRoot) { Join-Path $PSScriptRoot 'fleyai.exe' } else { '' }

function Get-File($u, $out) {
    try { Invoke-WebRequest -Uri $u -OutFile $out -UseBasicParsing; return } catch {}
    try { & curl.exe -fsSL --retry 2 -o $out $u; if ($LASTEXITCODE -eq 0) { return } } catch {}
    Start-BitsTransfer -Source $u -Destination $out
}

if ($local -and (Test-Path $local)) {
    Copy-Item $local $exe -Force
} else {
    Write-Host 'Downloading fleyai...'
    $ok = $false
    foreach ($u in $urls) {
        try { Get-File $u $tmp; if ((Get-Item $tmp).Length -gt 100000) { Move-Item $tmp $exe -Force; $ok = $true; break } } catch {}
    }
    if (-not $ok) {
        Write-Host "Could not download fleyai.exe. Download it by hand from https://github.com/$repo and run install.bat" -ForegroundColor Red
        return
    }
}

Unblock-File $exe -ErrorAction SilentlyContinue   # removes the "downloaded from the internet" mark, so SmartScreen stays quiet
$p = [Environment]::GetEnvironmentVariable('Path', 'User')
if (($p -split ';') -notcontains $dir) { [Environment]::SetEnvironmentVariable('Path', "$p;$dir", 'User') }
Remove-Item "$env:LOCALAPPDATA\fley\bin\fley.exe" -ErrorAction SilentlyContinue
& $exe setup
Write-Host 'Done! Open a NEW window and type:  fleyai'
