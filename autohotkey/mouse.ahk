;;
;; Manage button 5 and 6 of mouse by application
;;

XButton1::
    if WinActive("ahk_exe Revit.exe")
    {
        ; Simular Shift + MButton
        SendInput {Shift Down}
        SendInput {MButton Down}
        KeyWait XButton1
        SendInput {MButton Up}
        SendInput {Shift Up}
    }
    else if WinActive("ahk_exe InDesign.exe")
    {
        ; Simular Space + LButton
        Send {Space Down}      ; Send (en lugar de SendInput) para compatibilidad con InDesign
        Send {LButton Down}
        KeyWait XButton1
        Send {LButton Up}
        Send {Space Up}
    }
    else if WinActive("ahk_exe Sketchup.exe")
    {
        ; Simular Shift + MButton
        SendInput {Shift Down}
        SendInput {MButton Down}
        KeyWait XButton1
        SendInput {MButton Up}
        SendInput {Shift Up}
    }
    else if WinActive("ahk_exe Affinity.exe")
    {
        ; Simular Shift + MButton
        SendInput {Control Down}
        SendInput {MButton Down}
        KeyWait XButton1
        SendInput {MButton Up}
        SendInput {Control Up}
    }
    else
    {
        ; En cualquier otra ventana, comportamiento normal del botón
        SendInput {XButton1}
    }
    return

XButton2::
    if WinActive("ahk_exe Revit.exe")
    {
        ; En Revit: enviar clic central directamente
        SendInput {MButton}
    }
    else if WinActive("ahk_exe InDesign.exe") or WinActive("ahk_exe Sketchup.exe")
    {
        ; En InDesign y Sketchup: simular Alt (mantener presionado)
        SendInput {Alt Down}
        KeyWait XButton2
        SendInput {Alt Up}
    }
    else
    {
        ; En cualquier otra ventana, comportamiento normal
        SendInput {XButton2}
    }
    return

;;
;; Set gestures with mouse: drag and resize anywhere on the window
;;

; Drag window anywhere
#LButton::
    CoordMode, Mouse
    MouseGetPos, EWD_MouseStartX, EWD_MouseStartY, EWD_MouseWin
    WinGetPos, EWD_OriginalPosX, EWD_OriginalPosY,,, % wTitle := "ahk_id " EWD_MouseWin
    mv_mode = mv
    SetTimer, EWD_WatchMouse, 10
return

; Resize window
#RButton::
    CoordMode, Mouse
    MouseGetPos, EWD_MouseStartX, EWD_MouseStartY, EWD_MouseWin
    WinGetPos, ,, EWD_OriginalPosX, EWD_OriginalPosY, % wTitle := "ahk_id " EWD_MouseWin
    mv_mode = sz
    SetTimer, EWD_WatchMouse, 10
return

; Function for move and resize windows
EWD_WatchMouse:
    CoordMode, Mouse
    MouseGetPos, EWD_MouseX, EWD_MouseY
    SetWinDelay, -1   ; Makes the below move faster/smoother.
    if mv_mode = mv 
    {
        GetKeyState, EWD_MButtonState, LButton, P
        WinGetPos, EWD_WinX, EWD_WinY,,, %wTitle%
        WinMove, %wTitle%,, EWD_WinX + EWD_MouseX - EWD_MouseStartX, EWD_WinY + EWD_MouseY - EWD_MouseStartY
    }
    if mv_mode = sz 
    {
        GetKeyState, EWD_MButtonState, RButton, P
        WinGetPos, ,, Width, Height, %wTitle%
        WinMove, %wTitle%,,,, Width + EWD_MouseX - EWD_MouseStartX, Height + EWD_MouseY - EWD_MouseStartY
    }
    if EWD_MButtonState = U 
    {
        SetTimer, EWD_WatchMouse, off
        return
    }
    EWD_MouseStartX := EWD_MouseX
    EWD_MouseStartY := EWD_MouseY
    WinActivate %wTitle%
return
