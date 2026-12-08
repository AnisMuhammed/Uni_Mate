# Runs the app on a USB-connected Android device.
#
# The phone reaches the Laravel server through an adb reverse tunnel, so
# `127.0.0.1:8000` inside the app points at this computer. The tunnel is lost
# when the USB cable is reconnected or the adb server restarts, so this script
# re-creates it before every run.
#
# Usage:
#   .\scripts\run_device.ps1
#   .\scripts\run_device.ps1 -Device CP030220944813
#   .\scripts\run_device.ps1 --dart-define=API_BASE_URL=http://10.0.2.2:8000/api/v1

param(
    [int]$Port = 8000,
    [string]$Device,
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$FlutterArgs
)

$ErrorActionPreference = 'Stop'

function Find-Adb {
    $command = Get-Command adb -ErrorAction SilentlyContinue
    if ($command) {
        return $command.Source
    }

    $sdk = $env:ANDROID_HOME
    if (-not $sdk) {
        $sdk = Join-Path $env:LOCALAPPDATA 'Android\Sdk'
    }

    $candidate = Join-Path $sdk 'platform-tools\adb.exe'
    if (Test-Path $candidate) {
        return $candidate
    }

    throw 'adb was not found. Install Android platform-tools or add adb to PATH.'
}

$adb = Find-Adb
$adbArgs = @()
if ($Device) {
    $adbArgs += @('-s', $Device)
}

& $adb @adbArgs reverse "tcp:$Port" "tcp:$Port"
if ($LASTEXITCODE -ne 0) {
    throw "adb reverse tcp:$Port failed. Reconnect the USB cable and try again."
}

$listening = Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue
if (-not $listening) {
    Write-Warning "Nothing is listening on port $Port. Start the API first: php artisan serve"
}

Write-Host "USB tunnel ready: device tcp:$Port -> computer tcp:$Port"
& flutter run @FlutterArgs
