# ChatLock uninstaller - https://github.com/6KINDRED9/ChatLock
# Waits 15 minutes before removing anything, so it can't be used in the middle of a game.
# Closing this window during the countdown cancels the uninstall.

$cooldownMinutes = 15

Write-Host ''
Write-Host '=== ChatLock uninstaller ===' -ForegroundColor Cyan
Write-Host ''
Write-Host "ChatLock will be removed in $cooldownMinutes minutes."
Write-Host 'Close this window at any time to cancel.'
Write-Host ''

$end = (Get-Date).AddMinutes($cooldownMinutes)
while ((Get-Date) -lt $end) {
    $left = $end - (Get-Date)
    Write-Host -NoNewline ("`rTime left: {0:mm\:ss}   " -f $left)
    Start-Sleep -Seconds 1
}
Write-Host ''
Write-Host ''

# 1) Remove the scheduled tasks first, so nothing can restart the scripts
foreach ($name in @('Main', 'Guard')) {
    Unregister-ScheduledTask -TaskPath '\ChatLock\' -TaskName $name -Confirm:$false -ErrorAction SilentlyContinue
}
try {
    $svc = New-Object -ComObject Schedule.Service
    $svc.Connect()
    $svc.GetFolder('\').DeleteFolder('ChatLock', 0)
} catch { }
Write-Host '[1/3] Scheduled tasks removed.'

# 2) Stop the running scripts
Get-CimInstance Win32_Process -Filter "Name='AutoHotkey64.exe'" |
    Where-Object { $_.CommandLine -match 'ChatLock' } |
    ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
Start-Sleep -Seconds 1
Write-Host '[2/3] ChatLock stopped.'

# 3) Delete the installed scripts
Remove-Item -Recurse -Force (Join-Path $env:ProgramData 'ChatLock') -ErrorAction SilentlyContinue
Write-Host '[3/3] Files removed.'

Write-Host ''
Write-Host 'DONE. ChatLock is uninstalled. Enter works in League again.' -ForegroundColor Green
Write-Host 'AutoHotkey itself is still installed. You can remove it from Settings > Apps if you want.'
