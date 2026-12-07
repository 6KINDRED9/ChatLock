; ChatLock - https://github.com/6KINDRED9/ChatLock
; Blocks the Enter key while League of Legends is the active window,
; so the chat box can't be opened. Nothing else is touched:
; no game memory, no injected input, no automation.

#Requires AutoHotkey v2.0
#SingleInstance Ignore
#NoTrayIcon
Persistent
DetectHiddenWindows true
SetTitleMatchMode 2

; In-game (League of Legends.exe) and client (LeagueClientUx.exe: champ select, post-game lobby).
; The * prefix also catches Shift+Enter (all chat), Ctrl+Enter and Alt+Enter.
#HotIf WinActive("ahk_exe League of Legends.exe") || WinActive("ahk_exe LeagueClientUx.exe")
*Enter::return
*NumpadEnter::return
#HotIf

; If the guard script gets closed, start it again within a second.
SetTimer(KeepGuardAlive, 1000)

KeepGuardAlive() {
    if !WinExist(A_ScriptDir "\guard.ahk ahk_class AutoHotkey")
        Run('schtasks.exe /Run /TN "\ChatLock\Guard"', , "Hide")
}
