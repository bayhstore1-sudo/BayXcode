; BayXcode Windows installer (NSIS 3.x)
; Build: put your packaged app tree in ./release_stage, then run:
;   makensis build-windows.nsi

Unicode true
SetCompressor /SOLID lzma

!define APPNAME "BayXcode"
!define APPEXE "BayXcode.exe"
!define PUBLISHER "BayXcode"
!define VERSION "1.0.0"

; directory holding the packaged app to install (relative to this script)
!define STAGE "release_stage"

Name "${APPNAME}"
OutFile "BayXcode-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\BayXcode"
InstallDirRegKey HKCU "Software\BayXcode" "InstallDir"
RequestExecutionLevel user

Page directory
Page instfiles
UninstPage uninstConfirm
UninstPage instfiles

Section "Install"
  SetOutPath "$INSTDIR"
  File /r "${STAGE}\*.*"

  WriteRegStr HKCU "Software\BayXcode" "InstallDir" "$INSTDIR"
  WriteUninstaller "$INSTDIR\Uninstall BayXcode.exe"

  CreateShortCut "$DESKTOP\BayXcode.lnk" "$INSTDIR\${APPEXE}" "" "$INSTDIR\${APPEXE}" 0
  CreateDirectory "$SMPROGRAMS\BayXcode"
  CreateShortCut "$SMPROGRAMS\BayXcode\BayXcode.lnk" "$INSTDIR\${APPEXE}" "" "$INSTDIR\${APPEXE}" 0
  CreateShortCut "$SMPROGRAMS\BayXcode\Uninstall BayXcode.lnk" "$INSTDIR\Uninstall BayXcode.exe"

  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BayXcode" "DisplayName" "${APPNAME}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BayXcode" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BayXcode" "Publisher" "${PUBLISHER}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BayXcode" "DisplayIcon" "$INSTDIR\${APPEXE}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BayXcode" "UninstallString" "$INSTDIR\Uninstall BayXcode.exe"
SectionEnd

Section "Uninstall"
  Delete "$DESKTOP\BayXcode.lnk"
  Delete "$SMPROGRAMS\BayXcode\BayXcode.lnk"
  Delete "$SMPROGRAMS\BayXcode\Uninstall BayXcode.lnk"
  RMDir "$SMPROGRAMS\BayXcode"

  DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\BayXcode"
  DeleteRegKey HKCU "Software\BayXcode"

  RMDir /r "$INSTDIR"
SectionEnd
