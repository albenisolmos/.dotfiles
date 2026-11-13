; Remember
; ! <- Alt
; + <- Shift
; ^ <- Ctrl
; # <- Win

#Include %A_ScriptDir%\desktop_switcher.ahk
#Include %A_ScriptDir%\mouse.ahk
#Include %A_ScriptDir%\focus_app.ahk

#Persistent
#SingleInstance force

; If the script is not elevated, relaunch as administrator and kill current instance:
full_command_line := DllCall("GetCommandLine", "str")
if not (A_IsAdmin or RegExMatch(full_command_line, " /restart(?!\S)"))
{
    try ; leads to having the script re-launching itself as administrator
    {
        if A_IsCompiled
            Run *RunAs "%A_ScriptFullPath%" /restart
        else
            Run *RunAs "%A_AhkPath%" /restart "%A_ScriptFullPath%"
    }
    ExitApp
}

; Switch
^#q::switchDesktopByNumber(1)
^#w::switchDesktopByNumber(2)
^#e::switchDesktopByNumber(3)
^#r::switchDesktopByNumber(4)
; Move
;^#q::MoveCurrentWindowToDesktop(1)
;^#w::MoveCurrentWindowToDesktop(2)
;^#e::MoveCurrentWindowToDesktop(3)
;^#r::MoveCurrentWindowToDesktop(4)
; Window management
#t::WinSet, AlwaysOnTop, , A
#a::WinMaximize, A
#s::WinMinimize, A
#d::WinClose, A
; Open apps
#Enter::Run, wezterm-gui.exe
