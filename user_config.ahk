#Requires AutoHotkey v2.0
SetWorkingDir(A_ScriptDir)

; ====================
; === INSTRUCTIONS ===
; ====================
; 1. Any lines starting with ; are ignored
; 2. After changing this config file, run script file "desktop_switcher.ahk"
; 3. Every line is in the format HOTKEY => ACTION
; === SYMBOLS ===
; !   <- Alt
; +   <- Shift
; ^   <- Ctrl
; #   <- Win
; For more, visit https://www.autohotkey.com/docs/v2/Hotkeys.htm

; === EXAMPLES ===
; !n => switchDesktopToRight()             <- <Alt> + <N> will switch to the next desktop
; ^!Space => switchDesktopToRight()        <- <Ctrl> + <Alt> + <Space> will switch to next desktop
; CapsLock & n => switchDesktopToRight()   <- <CapsLock> + <N> will switch to the next desktop (& is necessary for non-modifier keys)

; ===========================
; === END OF INSTRUCTIONS ===
; ===========================

Hotkey("CapsLock & 1", (*) => switchDesktopByNumber(1))
Hotkey("CapsLock & 2", (*) => switchDesktopByNumber(2))
Hotkey("CapsLock & 3", (*) => switchDesktopByNumber(3))
Hotkey("CapsLock & 4", (*) => switchDesktopByNumber(4))
Hotkey("CapsLock & 5", (*) => switchDesktopByNumber(5))
Hotkey("CapsLock & 6", (*) => switchDesktopByNumber(6))
Hotkey("CapsLock & 7", (*) => switchDesktopByNumber(7))
Hotkey("CapsLock & 8", (*) => switchDesktopByNumber(8))
Hotkey("CapsLock & 9", (*) => switchDesktopByNumber(9))

Hotkey("CapsLock & Numpad1", (*) => switchDesktopByNumber(1))
Hotkey("CapsLock & Numpad2", (*) => switchDesktopByNumber(2))
Hotkey("CapsLock & Numpad3", (*) => switchDesktopByNumber(3))
Hotkey("CapsLock & Numpad4", (*) => switchDesktopByNumber(4))
Hotkey("CapsLock & Numpad5", (*) => switchDesktopByNumber(5))
Hotkey("CapsLock & Numpad6", (*) => switchDesktopByNumber(6))
Hotkey("CapsLock & Numpad7", (*) => switchDesktopByNumber(7))
Hotkey("CapsLock & Numpad8", (*) => switchDesktopByNumber(8))
Hotkey("CapsLock & Numpad9", (*) => switchDesktopByNumber(9))

; Hotkey("CapsLock & n", (*) => switchDesktopToRight())
; Hotkey("CapsLock & p", (*) => switchDesktopToLeft())
; Hotkey("CapsLock & s", (*) => switchDesktopToRight())
; Hotkey("CapsLock & a", (*) => switchDesktopToLeft())
; Hotkey("CapsLock & tab", (*) => switchDesktopToLastOpened())
;
; Hotkey("CapsLock & c", (*) => createVirtualDesktop())
; Hotkey("CapsLock & d", (*) => deleteVirtualDesktop())
;
; Hotkey("CapsLock & q", (*) => MoveCurrentWindowToDesktop(1))
; Hotkey("CapsLock & w", (*) => MoveCurrentWindowToDesktop(2))
; Hotkey("CapsLock & e", (*) => MoveCurrentWindowToDesktop(3))
; Hotkey("CapsLock & r", (*) => MoveCurrentWindowToDesktop(4))
; Hotkey("CapsLock & t", (*) => MoveCurrentWindowToDesktop(5))
; Hotkey("CapsLock & y", (*) => MoveCurrentWindowToDesktop(6))
; Hotkey("CapsLock & u", (*) => MoveCurrentWindowToDesktop(7))
; Hotkey("CapsLock & i", (*) => MoveCurrentWindowToDesktop(8))
; Hotkey("CapsLock & o", (*) => MoveCurrentWindowToDesktop(9))
;
; Hotkey("CapsLock & Right", (*) => MoveCurrentWindowToRightDesktop())
; Hotkey("CapsLock & Left", (*) => MoveCurrentWindowToLeftDesktop())

; === INSTRUCTIONS ===
; Below is the alternate key configuration. Delete symbol ; to enable.
; Note that ^!1 means "Ctrl + Alt + 1" and ^#1 means "Ctrl + Win + 1"
; === END OF INSTRUCTIONS ===

Hotkey("!1", (*) => switchDesktopByNumber(1))
Hotkey("!2", (*) => switchDesktopByNumber(2))
Hotkey("!3", (*) => switchDesktopByNumber(3))
Hotkey("!4", (*) => switchDesktopByNumber(4))
Hotkey("!5", (*) => switchDesktopByNumber(5))
Hotkey("!6", (*) => switchDesktopByNumber(6))
Hotkey("!7", (*) => switchDesktopByNumber(7))
Hotkey("!8", (*) => switchDesktopByNumber(8))
Hotkey("!9", (*) => switchDesktopByNumber(9))

Hotkey("!Numpad1", (*) => switchDesktopByNumber(1))
Hotkey("!Numpad2", (*) => switchDesktopByNumber(2))
Hotkey("!Numpad3", (*) => switchDesktopByNumber(3))
Hotkey("!Numpad4", (*) => switchDesktopByNumber(4))
Hotkey("!Numpad5", (*) => switchDesktopByNumber(5))
Hotkey("!Numpad6", (*) => switchDesktopByNumber(6))
Hotkey("!Numpad7", (*) => switchDesktopByNumber(7))
Hotkey("!Numpad8", (*) => switchDesktopByNumber(8))
Hotkey("!Numpad9", (*) => switchDesktopByNumber(9))

; Hotkey("^!n", (*) => switchDesktopToRight())
; Hotkey("^!p", (*) => switchDesktopToLeft())
; Hotkey("^!s", (*) => switchDesktopToRight())
; Hotkey("^!a", (*) => switchDesktopToLeft())
; Hotkey("^!tab", (*) => switchDesktopToLastOpened())

; Hotkey("^!c", (*) => createVirtualDesktop())
; Hotkey("^!d", (*) => deleteVirtualDesktop())

Hotkey("+#1", (*) => MoveCurrentWindowToDesktop(1))
Hotkey("+#2", (*) => MoveCurrentWindowToDesktop(2))
Hotkey("+#3", (*) => MoveCurrentWindowToDesktop(3))
Hotkey("+#4", (*) => MoveCurrentWindowToDesktop(4))
Hotkey("+#5", (*) => MoveCurrentWindowToDesktop(5))
Hotkey("+#6", (*) => MoveCurrentWindowToDesktop(6))
Hotkey("+#7", (*) => MoveCurrentWindowToDesktop(7))
Hotkey("+#8", (*) => MoveCurrentWindowToDesktop(8))
Hotkey("+#9", (*) => MoveCurrentWindowToDesktop(9))

Hotkey("+#Numpad1", (*) => MoveCurrentWindowToDesktop(1))
Hotkey("+#Numpad2", (*) => MoveCurrentWindowToDesktop(2))
Hotkey("+#Numpad3", (*) => MoveCurrentWindowToDesktop(3))
Hotkey("+#Numpad4", (*) => MoveCurrentWindowToDesktop(4))
Hotkey("+#Numpad5", (*) => MoveCurrentWindowToDesktop(5))
Hotkey("+#Numpad6", (*) => MoveCurrentWindowToDesktop(6))
Hotkey("+#Numpad7", (*) => MoveCurrentWindowToDesktop(7))
Hotkey("+#Numpad8", (*) => MoveCurrentWindowToDesktop(8))
Hotkey("+#Numpad9", (*) => MoveCurrentWindowToDesktop(9))

Hotkey("+#Right", (*) => MoveCurrentWindowToRightDesktop())
Hotkey("+#Left", (*) => MoveCurrentWindowToLeftDesktop())

; Hotkey("^#+Right", (*) => MoveCurrentWindowToRightDesktop())
; Hotkey("^#+Left", (*) => MoveCurrentWindowToLeftDesktop())
