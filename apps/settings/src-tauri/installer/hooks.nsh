; The dock (cenit.exe) is a bundled sidecar, not the Tauri main binary, so the
; installer stops and starts it itself.
!include "${__FILEDIR__}\taskbar.nsh"
!define CENIT_INSTALLER_DIRECTORY "${__FILEDIR__}"
!include "${__FILEDIR__}\privacy-preferences.nsh"

; Quits the dock, gives the Windows taskbar back and waits for every
; cenit.exe (dock and watchdog) to exit, so its file can be replaced.
!macro CENIT_STOP_DOCK
  ${If} ${FileExists} "$INSTDIR\cenit.exe"
    ExecWait '"$INSTDIR\cenit.exe" --quit'
  ${EndIf}
  StrCpy $CenitDockStopped 0
  StrCpy $R8 0
  ${Do}
    nsis_tauri_utils::FindProcessCurrentUser "cenit.exe"
    Pop $R9
    ${If} $R9 <> 0
      StrCpy $CenitDockStopped 1
      ${Break}
    ${EndIf}
    ${If} $R8 >= 100
      ${Break}
    ${EndIf}
    ${If} $R8 >= 50
      ; Still running after 5 s: force it, for up to 5 s more. Once is not
      ; enough: a stopped process takes a moment to go, and another copy may
      ; start meanwhile (Claude Code's hook).
      nsis_tauri_utils::KillProcessCurrentUser "cenit.exe"
      Pop $R9
    ${EndIf}
    Sleep 100
    IntOp $R8 $R8 + 1
  ${Loop}
  StrCpy $CenitTaskbarRestored 0
  ${If} $CenitDockStopped = 1
    !insertmacro CENIT_RESTORE_TASKBAR
    ; Not while Cenit runs: the install stops there and leaves it as it was,
    ; and without its hook the genie would no longer catch a minimize.
    !insertmacro CENIT_FREE_HOOK
    !insertmacro CENIT_STOP_SETTINGS
  ${EndIf}
!macroend

; Settings (cenit-settings.exe, the main binary) may still be running: the
; window an update was started from, or a background update the dock began.
; Only the dock, its helpers or Settings itself start it, and they are gone
; by now, so once stopped it stays stopped. Left to the template's Restart
; Manager check instead, a copy it could not end aborted the install with
; "Failed to kill Cenit" (issue #286).
!macro CENIT_STOP_SETTINGS
  StrCpy $R8 0
  ${Do}
    nsis_tauri_utils::FindProcessCurrentUser "cenit-settings.exe"
    Pop $R9
    ${If} $R9 <> 0
    ${OrIf} $R8 >= 30
      ${Break}
    ${EndIf}
    nsis_tauri_utils::KillProcessCurrentUser "cenit-settings.exe"
    Pop $R9
    Sleep 100
    IntOp $R8 $R8 + 1
  ${Loop}
!macroend

; The genie's hook DLL is loaded into other programs while the dock runs.
; They let go of it once the dock has quit and they handle a message, which
; it prompts, but an idle one may still hold it. A file in use can be renamed,
; though not replaced or deleted: move it aside, so the new copy can be
; written, and delete it (and any left from earlier runs) where possible.
!macro CENIT_FREE_HOOK
  Push $9
  Delete "$INSTDIR\cenit_hook.*.old"
  ${If} ${FileExists} "$INSTDIR\cenit_hook.dll"
    System::Call 'kernel32::GetTickCount() i.r9'
    Rename "$INSTDIR\cenit_hook.dll" "$INSTDIR\cenit_hook.$9.old"
    Delete "$INSTDIR\cenit_hook.$9.old"
  ${EndIf}
  ClearErrors
  Pop $9
!macroend

!macro NSIS_HOOK_PREINSTALL
  !insertmacro CENIT_STOP_DOCK
  ${If} $CenitDockStopped <> 1
    SetErrorLevel 2
    Abort "Cenit did not close, so nothing was changed. Please try again."
  ${EndIf}
!macroend

!macro NSIS_HOOK_POSTINSTALL
  ${If} $CenitPrivacyOffline = 1
    Push "$APPDATA\Cenit"
    Call CenitApplyPrivacyPreferences
    ${If} ${Errors}
      Abort "Could not save privacy preferences. Cenit has not been started."
    ${EndIf}
  ${EndIf}
  ; Updates keep whatever the user chose in Settings.
  ${If} $UpdateMode <> 1
    ExecWait '"$INSTDIR\cenit.exe" --autostart on'
  ${EndIf}
  ; Unelevated, even if the installer was run as administrator.
  nsis_tauri_utils::RunAsUser "$INSTDIR\cenit.exe" ""
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  !insertmacro CENIT_STOP_DOCK
  ${If} $CenitTaskbarRestored <> 1
    SetErrorLevel 2
    Abort "Windows taskbar restoration could not be verified. Uninstall stopped before removing Cenit or recovery data. Retry when Explorer is responding."
  ${EndIf}
  ; Removes the logon task (and an older Run entry), which would otherwise
  ; keep pointing at the deleted cenit.exe. Updates keep it.
  ${If} $UpdateMode <> 1
  ${AndIf} ${FileExists} "$INSTDIR\cenit.exe"
    ExecWait '"$INSTDIR\cenit.exe" --autostart off'
    ; Claude Code would keep calling the deleted file.
    ExecWait '"$INSTDIR\cenit.exe" --remove-claude-hooks'
  ${EndIf}
!macroend

!macro NSIS_HOOK_POSTUNINSTALL
  ${If} $UpdateMode <> 1
    SetShellVarContext current
    ; Never erase a recovery record unless restoration has been confirmed.
    ${If} $CenitTaskbarRestored = 1
      RmDir /r "$LOCALAPPDATA\Cenit"
    ${EndIf}
    ; Where Cenit remembers that it starts with Windows.
    DeleteRegKey HKCU "Software\Cenit"
    ${If} $DeleteAppDataCheckboxState = 1
      RmDir /r "$APPDATA\Cenit"
    ${EndIf}
  ${EndIf}
!macroend
