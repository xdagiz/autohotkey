#Requires AutoHotkey v2.0
#SingleInstance Force
SetWorkingDir(A_ScriptDir)
SendMode("Input")

; Globals
global DesktopCount := 2
global CurrentDesktop := 1
global LastOpenedDesktop := 1

; DLL
global hVirtualDesktopAccessor := DllCall("LoadLibrary", "Str", A_ScriptDir "\VirtualDesktopAccessor.dll", "Ptr")
if (!hVirtualDesktopAccessor) {
  MsgBox("Failed to load VirtualDesktopAccessor.dll. Ensure it is in the script directory.")
  ExitApp
}
global IsWindowOnDesktopNumberProc := DllCall("GetProcAddress", "Ptr", hVirtualDesktopAccessor, "AStr", "IsWindowOnDesktopNumber", "Ptr")
global MoveWindowToDesktopNumberProc := DllCall("GetProcAddress", "Ptr", hVirtualDesktopAccessor, "AStr", "MoveWindowToDesktopNumber", "Ptr")
global GoToDesktopNumberProc := DllCall("GetProcAddress", "Ptr", hVirtualDesktopAccessor, "AStr", "GoToDesktopNumber", "Ptr")
if (!IsWindowOnDesktopNumberProc || !MoveWindowToDesktopNumberProc || !GoToDesktopNumberProc) {
  MsgBox("Failed to get function addresses from VirtualDesktopAccessor.dll.")
  ExitApp
}

; Main
SetKeyDelay(75)
mapDesktopsFromRegistry()
OutputDebug("[loading] desktops: " DesktopCount " current: " CurrentDesktop)

#Include "user_config.ahk"
return

mapDesktopsFromRegistry() {
  global CurrentDesktop, DesktopCount

  IdLength := 32
  SessionId := getSessionId()
  CurrentDesktopId := ""
  if (SessionId) {
    try {
      CurrentDesktopId := RegRead("HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VirtualDesktops", "CurrentVirtualDesktop")
    } catch {
      try {
        CurrentDesktopId := RegRead("HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\SessionInfo\" SessionId "\VirtualDesktops", "CurrentVirtualDesktop")
      }
    }
    if (CurrentDesktopId) {
      IdLength := StrLen(CurrentDesktopId)
    }
  }

  DesktopList := RegRead("HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VirtualDesktops", "VirtualDesktopIDs")
  if (DesktopList) {
    DesktopListLength := StrLen(DesktopList)
    DesktopCount := Floor(DesktopListLength / IdLength)
  } else {
    DesktopCount := 1
  }

  i := 0
  while (CurrentDesktopId && i < DesktopCount) {
    StartPos := (i * IdLength) + 1
    DesktopIter := SubStr(DesktopList, StartPos, IdLength)
    OutputDebug("The iterator is pointing at " DesktopIter " and count is " i)
    if (DesktopIter = CurrentDesktopId) {
      CurrentDesktop := i + 1
      OutputDebug("Current desktop number is " CurrentDesktop " with an ID of " DesktopIter)
      break
    }
    i++
  }
}

getSessionId() {
  ProcessId := DllCall("GetCurrentProcessId", "UInt")
  OutputDebug("Current Process Id: " ProcessId)

  SessionId := 0
  DllCall("ProcessIdToSessionId", "UInt", ProcessId, "UInt*", &SessionId)
  OutputDebug("Current Session Id: " SessionId)
  return SessionId
}

_switchDesktopToTarget(targetDesktop) {
  global CurrentDesktop, DesktopCount, LastOpenedDesktop

  if (targetDesktop > DesktopCount || targetDesktop < 1 || targetDesktop = CurrentDesktop) {
    OutputDebug("[invalid] target: " targetDesktop " current: " CurrentDesktop)
    return
  }

  LastOpenedDesktop := CurrentDesktop
  taskbarHwnd := DllCall("FindWindow", "Str", "Shell_TrayWnd", "Ptr", 0, "UPtr")
  if (taskbarHwnd) {
    DllCall("SetForegroundWindow", "UPtr", taskbarHwnd)
  }

  DllCall(GoToDesktopNumberProc, "Int", targetDesktop - 1)
  focusTheForemostWindow(targetDesktop)
}

updateGlobalVariables() {
  mapDesktopsFromRegistry()
}

switchDesktopByNumber(targetDesktop) {
  global CurrentDesktop, DesktopCount
  updateGlobalVariables()
  _switchDesktopToTarget(targetDesktop)
}

switchDesktopToLastOpened() {
  global CurrentDesktop, DesktopCount, LastOpenedDesktop
  updateGlobalVariables()
  _switchDesktopToTarget(LastOpenedDesktop)
}

switchDesktopToRight() {
  global CurrentDesktop, DesktopCount
  updateGlobalVariables()
  _switchDesktopToTarget(CurrentDesktop = DesktopCount ? 1 : CurrentDesktop + 1)
}

switchDesktopToLeft() {
  global CurrentDesktop, DesktopCount
  updateGlobalVariables()
  _switchDesktopToTarget(CurrentDesktop = 1 ? DesktopCount : CurrentDesktop - 1)
}

focusTheForemostWindow(targetDesktop) {
  foremostWindowId := getForemostWindowIdOnDesktop(targetDesktop)
  if (isWindowNonMinimized(foremostWindowId)) {
    DllCall("SetForegroundWindow", "UPtr", foremostWindowId)
  }
}

isWindowNonMinimized(windowId) {
  if (!windowId) {
    return false
  }
  MMX := WinGetMinMax("ahk_id " windowId)
  return MMX != -1
}

getForemostWindowIdOnDesktop(n) {
  n := n - 1
  winIDList := WinGetList()
  for windowID in winIDList {
    ; Validate window handle
    if (!WinExist("ahk_id " windowID)) {
      OutputDebug("Skipping invalid window ID: " windowID)
      continue
    }
    try {
      windowIsOnDesktop := DllCall(IsWindowOnDesktopNumberProc, "Ptr", windowID, "UInt", n, "Int")
      if (windowIsOnDesktop = 1) {
        OutputDebug("Found window " windowID " on desktop " n + 1)
        return windowID
      }
    } catch as e {
      OutputDebug("DllCall error for window ID " windowID ": " e.Message)
      continue
    }
  }
  return 0
}

MoveCurrentWindowToDesktop(desktopNumber) {
  activeHwnd := WinGetID("A")
  if (!activeHwnd) {
    OutputDebug("No active window found")
    return
  }
  DllCall(MoveWindowToDesktopNumberProc, "Ptr", activeHwnd, "UInt", desktopNumber - 1)
  switchDesktopByNumber(desktopNumber)
}

MoveCurrentWindowToRightDesktop() {
  global CurrentDesktop, DesktopCount
  updateGlobalVariables()
  activeHwnd := WinGetID("A")
  if (!activeHwnd) {
    OutputDebug("No active window found")
    return
  }
  DllCall(MoveWindowToDesktopNumberProc, "Ptr", activeHwnd, "UInt", (CurrentDesktop = DesktopCount ? 1 : CurrentDesktop + 1) - 1)
  _switchDesktopToTarget(CurrentDesktop = DesktopCount ? 1 : CurrentDesktop + 1)
}

MoveCurrentWindowToLeftDesktop() {
  global CurrentDesktop, DesktopCount
  updateGlobalVariables()
  activeHwnd := WinGetID("A")
  if (!activeHwnd) {
    OutputDebug("No active window found")
    return
  }
  DllCall(MoveWindowToDesktopNumberProc, "Ptr", activeHwnd, "UInt", (CurrentDesktop = 1 ? DesktopCount : CurrentDesktop - 1) - 1)
  _switchDesktopToTarget(CurrentDesktop = 1 ? DesktopCount : CurrentDesktop - 1)
}

createVirtualDesktop() {
  global CurrentDesktop, DesktopCount
  Send("{#^d}")
  DesktopCount++
  CurrentDesktop := DesktopCount
  OutputDebug("[create] desktops: " DesktopCount " current: " CurrentDesktop)
}

deleteVirtualDesktop() {
  global CurrentDesktop, DesktopCount, LastOpenedDesktop
  Send("{#^F4}")
  if (LastOpenedDesktop >= CurrentDesktop) {
    LastOpenedDesktop--
  }
  DesktopCount--
  CurrentDesktop--
  OutputDebug("[delete] desktops: " DesktopCount " current: " CurrentDesktop)
}
