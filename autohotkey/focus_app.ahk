#NoEnv
SetWorkingDir %A_ScriptDir%
CoordMode, Mouse, Window
SendMode Input

; =========================================================================
; [Win + F] - Enfocar Explorador de Archivos o abrir uno nuevo
; =========================================================================
#f::
if WinExist("ahk_class CabinetWClass") ; Clase interna de las ventanas del Explorador de Windows
{
    WinActivate, ahk_class CabinetWClass
}
else
{
    Run, explorer.exe
}
return


; =========================================================================
; [Win + B] - Enfocar navegadores activos (Zen, Thorium, Chrome, Helium) o abrir por defecto
; =========================================================================
#b::
; Comprobamos uno por uno en orden de prioridad o existencia
if WinExist("ahk_exe zen.exe")
{
    WinActivate, ahk_exe zen.exe
}
else if WinExist("ahk_exe thorium.exe")
{
    WinActivate, ahk_exe thorium.exe
}
else if WinExist("ahk_exe chrome.exe")
{
    WinActivate, ahk_exe chrome.exe
}
else if WinExist("ahk_exe helium.exe") ; Cambia el nombre del .exe si el ejecutable exacto se llama diferente
{
    WinActivate, ahk_exe helium.exe
}
else
{
    ; Si ninguno de estos navegadores está abierto, lanza el navegador por defecto del sistema
    Run, cmd.exe /c start "", , Hide
}
return


; =========================================================================
; [Win + R] - Enfocar Autodesk Revit (Nunca abre instancias nuevas)
; =========================================================================
#r::
if WinExist("ahk_exe revit.exe")
{
    WinActivate, ahk_exe revit.exe
}
else
{
    ; Opcional: Puedes dejar un aviso discreto en la barra de tareas si intentas usar el atajo y Revit está cerrado
    ; En este caso, simplemente no hace nada si no está abierto, cumpliendo con no abrir instancias nuevas.
}
return
