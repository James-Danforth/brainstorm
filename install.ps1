# Brainstorm Installer for Windows (PowerShell)
# Usage: irm https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.ps1 | iex
$ErrorActionPreference = "Stop"

$Repo = "James-Danforth/brainstorm"
$InstallDir = Join-Path $env:USERPROFILE ".brainstorm"
$BinDir = Join-Path $InstallDir "bin"
$Asset = "brainstorm-windows-x86_64.zip"
$Url = "https://github.com/$Repo/releases/latest/download/$Asset"

Write-Host "Installing Brainstorm from $Url ..." -ForegroundColor Cyan
New-Item -ItemType Directory -Force $InstallDir, $BinDir | Out-Null

$TmpZip = Join-Path $env:TEMP $Asset
$TmpDir = Join-Path $env:TEMP "brainstorm_install_tmp"
if (Test-Path $TmpDir) { Remove-Item -Recurse -Force $TmpDir }

Invoke-WebRequest -Uri $Url -OutFile $TmpZip
Expand-Archive -Path $TmpZip -DestinationPath $TmpDir -Force

$DestExe = Join-Path $BinDir "brainstorm.exe"
$OldExe = Join-Path $BinDir "brainstorm.exe.old"
if (Test-Path $OldExe) { Remove-Item -Force $OldExe -ErrorAction SilentlyContinue }
if (Test-Path $DestExe) {
    try { Move-Item -Force $DestExe $OldExe -ErrorAction Stop } catch {}
}
Copy-Item (Join-Path $TmpDir "brainstorm.exe") $DestExe -Force
if (Test-Path $OldExe) { Remove-Item -Force $OldExe -ErrorAction SilentlyContinue }
Copy-Item -Recurse -Force (Join-Path $TmpDir "runtime") $InstallDir
Copy-Item -Recurse -Force (Join-Path $TmpDir "stdlib") $InstallDir
if (Test-Path (Join-Path $TmpDir "SKILL.md")) {
    Copy-Item (Join-Path $TmpDir "SKILL.md") (Join-Path $InstallDir "SKILL.md") -Force
}

Remove-Item -Force $TmpZip -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force $TmpDir -ErrorAction SilentlyContinue

# Add ~/.brainstorm/bin to User PATH if missing
$UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (-not ($UserPath -split ";" | Where-Object { $_ -eq $BinDir })) {
    [Environment]::SetEnvironmentVariable("Path", "$UserPath;$BinDir", "User")
    $env:Path = "$env:Path;$BinDir"
    Write-Host "Added $BinDir to your User PATH (restart terminal if needed)." -ForegroundColor Yellow
}

# Check for Clang/LLVM
$HasClang = (Test-Path "C:\Program Files\LLVM\bin\clang.exe") -or (Get-Command clang -ErrorAction SilentlyContinue)
if (-not $HasClang) {
    Write-Host "NOTE: Clang/LLVM is required to compile native binaries. Install with:" -ForegroundColor Yellow
    Write-Host "  winget install LLVM.LLVM" -ForegroundColor White
}

Write-Host "Brainstorm installed! Try:" -ForegroundColor Green
Write-Host "  brainstorm --version" -ForegroundColor White
Write-Host "  brainstorm init hello && brainstorm --project hello run" -ForegroundColor White
