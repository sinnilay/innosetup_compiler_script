[Setup]
AppId=VoiceLoggerService
AppName=VoiceLogger Service
AppVersion=1.0.1.22
DefaultDirName={pf}\VoiceLogger\VoiceLogger Service
DefaultGroupName=VoiceLogger
OutputDir=Output
OutputBaseFilename=VoiceLoggerInstaller_1.0.1.22
Compression=lzma
SolidCompression=yes
PrivilegesRequired=admin
ArchitecturesInstallIn64BitMode=x64

[Files]
Source: "VoiceLogger.exe"; DestDir: "{app}"; Flags: ignoreversion restartreplace
Source: "VoiceLoggerDatabase.exe"; DestDir: "{app}"; Flags: ignoreversion restartreplace
Source: "RegisterService.exe"; DestDir: "{app}"; Flags: ignoreversion restartreplace
Source: "UnregisterService.exe"; DestDir: "{app}"; Flags: ignoreversion restartreplace

[Run]
; STEP 1 - Database setup (VISIBLE so password prompt appears)
Filename: "{app}\VoiceLoggerDatabase.exe"; Flags: waituntilterminated

; STEP 2 - Register Windows Service
Filename: "{app}\RegisterService.exe"; Flags: waituntilterminated

[UninstallRun]
; Stop & Delete Service on uninstall
Filename: "{app}\UnregisterService.exe"; Flags: waituntilterminated