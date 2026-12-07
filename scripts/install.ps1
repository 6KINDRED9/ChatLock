# ChatLock installer - https://github.com/6KINDRED9/ChatLock
$ErrorActionPreference = 'Stop'

function Find-AHK {
    $roots = @("$env:ProgramFiles\AutoHotkey", "$env:LOCALAPPDATA\Programs\AutoHotkey")
    foreach ($r in $roots) {
        if (-not (Test-Path $r)) { continue }
        $hit = Get-ChildItem -Path $r -Filter 'AutoHotkey64.exe' -Recurse -ErrorAction SilentlyContinue |
               Where-Object { $_.VersionInfo.FileVersion -like '2.*' } |
               Select-Object -First 1
        if ($hit) { return $hit.FullName }
    }
    return $null
}

try {
    Write-Host ''
    Write-Host '=== ChatLock installer ===' -ForegroundColor Cyan
    Write-Host ''
    Write-Host 'This will:'
    Write-Host '  - install AutoHotkey v2 with winget if it is missing (free, official package)'
    Write-Host '  - copy the ChatLock scripts to C:\ProgramData\ChatLock'
    Write-Host '  - add two scheduled tasks (\ChatLock\Main and \ChatLock\Guard) that start'
    Write-Host '    ChatLock at logon and restart it if it gets closed'
    Write-Host ''
    Write-Host 'Result: Enter does nothing while League of Legends is the active window.'
    Write-Host 'To remove it later, run "Uninstall ChatLock.bat" (15-minute cooldown).'
    Write-Host ''
    Read-Host 'Press Enter to install, or close this window to cancel' | Out-Null

    # 1) AutoHotkey v2
    $ahk = Find-AHK
    if ($ahk) {
        Write-Host '[1/4] AutoHotkey v2 found.'
    } else {
        if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
            throw 'AutoHotkey v2 is not installed and winget is not available. Install AutoHotkey v2 from https://www.autohotkey.com and run this installer again.'
        }
        Write-Host '[1/4] Installing AutoHotkey v2 with winget...'
        winget install --id AutoHotkey.AutoHotkey -e --silent --accept-source-agreements --accept-package-agreements
        $ahk = Find-AHK
        if (-not $ahk) {
            throw 'AutoHotkey v2 could not be installed. Install it from https://www.autohotkey.com and run this installer again.'
        }
    }
    Write-Host "      $ahk"

    # 2) Copy the scripts to a folder that needs admin rights to edit
    $dest = Join-Path $env:ProgramData 'ChatLock'
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Copy-Item -Force (Join-Path $PSScriptRoot 'lock.ahk')  $dest
    Copy-Item -Force (Join-Path $PSScriptRoot 'guard.ahk') $dest
    Write-Host "[2/4] Scripts copied to $dest"

    # 3) Two scheduled tasks: start at logon, re-launch every minute, run elevated
    $user      = "$env:USERDOMAIN\$env:USERNAME"
    $principal = New-ScheduledTaskPrincipal -UserId $user -LogonType Interactive -RunLevel Highest
    $settings  = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries `
                   -ExecutionTimeLimit ([TimeSpan]::Zero) -MultipleInstances IgnoreNew -StartWhenAvailable
    $atLogon   = New-ScheduledTaskTrigger -AtLogOn -User $user
    $everyMin  = New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(1) `
                   -RepetitionInterval (New-TimeSpan -Minutes 1) -RepetitionDuration (New-TimeSpan -Days 3650)

    foreach ($pair in @(@('Main', 'lock.ahk'), @('Guard', 'guard.ahk'))) {
        $action = New-ScheduledTaskAction -Execute $ahk -Argument ('"' + (Join-Path $dest $pair[1]) + '"')
        Register-ScheduledTask -TaskPath '\ChatLock\' -TaskName $pair[0] -Action $action `
            -Trigger @($atLogon, $everyMin) -Principal $principal -Settings $settings -Force | Out-Null
    }
    Write-Host '[3/4] Scheduled tasks created.'

    # 4) Start now and check
    Start-ScheduledTask -TaskPath '\ChatLock\' -TaskName 'Main'
    Start-ScheduledTask -TaskPath '\ChatLock\' -TaskName 'Guard'
    Start-Sleep -Seconds 3
    $running = Get-CimInstance Win32_Process -Filter "Name='AutoHotkey64.exe'" |
               Where-Object { $_.CommandLine -match 'ChatLock' }
    $lockOk  = [bool]($running | Where-Object { $_.CommandLine -match 'lock\.ahk' })
    $guardOk = [bool]($running | Where-Object { $_.CommandLine -match 'guard\.ahk' })

    Write-Host ''
    if ($lockOk -and $guardOk) {
        Write-Host '[4/4] DONE. ChatLock is running.' -ForegroundColor Green
        Write-Host 'Test it: open the Practice Tool and press Enter. The chat box should not open.'
    } else {
        Write-Host "[4/4] Something is not running (lock=$lockOk, guard=$guardOk)." -ForegroundColor Yellow
        Write-Host 'Please open an issue on GitHub with a screenshot of this window.'
    }
} catch {
    Write-Host ''
    Write-Host ('ERROR: ' + $_.Exception.Message) -ForegroundColor Red
    exit 1
}
