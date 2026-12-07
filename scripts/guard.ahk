; ChatLock guard - https://github.com/6KINDRED9/ChatLock
; Keeps lock.ahk running: if it gets closed, it is started again within a second.

#Requires AutoHotkey v2.0
#SingleInstance Ignore
#NoTrayIcon
Persistent
DetectHiddenWindows true
SetTitleMatchMode 2

SetTimer(KeepLockAlive, 1000)

KeepLockAlive() {
    if !WinExist(A_ScriptDir "\lock.ahk ahk_class AutoHotkey")
        Run('schtasks.exe /Run /TN "\ChatLock\Main"', , "Hide")
}
