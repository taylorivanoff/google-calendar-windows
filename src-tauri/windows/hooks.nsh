; Startup + google-calendar-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Calendar" '"$INSTDIR\Google Calendar.exe"'
  WriteRegStr HKCU "Software\Classes\google-calendar-windows" "" "URL:Google Calendar"
  WriteRegStr HKCU "Software\Classes\google-calendar-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\google-calendar-windows\shell\open\command" "" '"$INSTDIR\Google Calendar.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Calendar"
  DeleteRegKey HKCU "Software\Classes\google-calendar-windows"
!macroend
