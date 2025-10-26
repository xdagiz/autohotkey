#Requires AutoHotkey v2.0
; AutoHotkey Essential Remaps & Enhancements
; -----------------------------
; Remap CapsLock to ESC
; -----------------------------
CapsLock::Esc
Esc::CapsLock

; -----------------------------
; Move window with Alt + Left Mouse Button (like Linux)
; -----------------------------
!LButton:: {
  CoordMode "Mouse", "Screen"
  MouseGetPos &x0, &y0, &win
  WinGetPos &wx, &wy, , , "ahk_id " win
  dx := x0 - wx
  dy := y0 - wy
  while GetKeyState("LButton", "P") {
    MouseGetPos &x1, &y1
    WinMove x1 - dx, y1 - dy, , , "ahk_id " win
  }
}

; -----------------------------
; Quick Text Expansions
; -----------------------------
;:*:shrug::¯\_(ツ)_/¯
;:*:lenny::( ͡° ͜ʖ ͡°)
; :*:dash::—
; :*:tm::™

; -----------------------------
; Swap Left Alt and Ctrl
; -----------------------------
; LAlt::LCtrl
; LCtrl::LAlt

; -----------------------------
; Vim-style Navigation
; -----------------------------
!h:: Send "{Left}"
; !j::Send "{Down}"
; !k::Send "{Up}"
!l:: Send "{Right}"
; ^D:: Send "{PgDn}"
; ^U:: Send "{PgUp}"

; -----------------------------
; Scroll with Keyboard
; -----------------------------
^Up:: Send "{WheelUp}"
^Down:: Send "{WheelDown}"
^!Left:: Send "{WheelLeft}"
^!Right:: Send "{WheelRight}"
#HotIf !WinActive("ahk_class CASCADIA_HOSTING_WINDOW_CLASS")
^U:: Send "{WheelUp}"
#HotIf !WinActive("ahk_class CASCADIA_HOSTING_WINDOW_CLASS")
^D:: Send "{WheelDown}"

^!t:: Run "wt.exe"
