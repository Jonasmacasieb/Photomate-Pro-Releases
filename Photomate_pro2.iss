; ======================================================
; Photomate Pro Installer
; ======================================================

#define ProjectDir ExtractFileDir(SourcePath)
#define AppExe AddBackslash(ProjectDir) + "dist\Photomate_Pro_Dist\Photomate_Pro.exe"
#define AppVersion GetFileVersion(AppExe)

[Setup]

; ------------------------------------------------------
; Application Information
; ------------------------------------------------------

AppId={{A1C8D2E4-5F6A-4B7C-8D9E-10F21A3B4C5D}
AppName=Photomate Pro
AppVersion={#AppVersion}
AppPublisher=Shezart
AppPublisherURL=https://github.com/jonasmacasieb

VersionInfoVersion={#AppVersion}
VersionInfoCompany=Shezart
VersionInfoDescription=Photomate Pro
VersionInfoCopyright=© Shezart

; ------------------------------------------------------
; Installation
; ------------------------------------------------------

DefaultDirName={localappdata}\Programs\Photomate Pro
DefaultGroupName=Photomate Pro

DisableProgramGroupPage=yes

OutputDir={#ProjectDir}\dist
OutputBaseFilename=Photomate_Pro_Installer

Compression=lzma2
SolidCompression=yes
WizardStyle=modern

; No Administrator Required
PrivilegesRequired=lowest

ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

AppMutex=PhotomatePro
CloseApplications=yes
RestartApplications=no

SetupIconFile={#ProjectDir}\assets\icon.ico
UninstallDisplayIcon={app}\Photomate_Pro.exe

; ------------------------------------------------------
; Languages
; ------------------------------------------------------

[Languages]

Name: "english"; MessagesFile: "compiler:Default.isl"

; ------------------------------------------------------
; Optional Tasks
; ------------------------------------------------------

[Tasks]

Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: unchecked

; ------------------------------------------------------
; Files
; ------------------------------------------------------

[Files]

; Copy the full PyInstaller distribution recursively, including assets\tutorial.
Source: "{#ProjectDir}\dist\Photomate_Pro_Dist\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

; ------------------------------------------------------
; Start Menu Shortcut
; ------------------------------------------------------

[Icons]

Name: "{group}\Photomate Pro"; Filename: "{app}\Photomate_Pro.exe"

Name: "{autodesktop}\Photomate Pro"; Filename: "{app}\Photomate_Pro.exe"; Tasks: desktopicon

; ------------------------------------------------------
; Run After Installation
; ------------------------------------------------------

[Run]

Filename: "{app}\Photomate_Pro.exe"; Description: "Launch Photomate Pro"; Flags: nowait postinstall skipifsilent

; Try to revoke the current Supabase session before the executable is removed.
[UninstallRun]

Filename: "{app}\Photomate_Pro.exe"; Parameters: "--uninstall-logout"; Flags: runhidden waituntilterminated; StatusMsg: "Signing out of Photomate Pro..."

; Keep user settings and production files, but remove this device's saved login.
[UninstallDelete]

Type: files; Name: "{localappdata}\Photomate Pro\supabase_session.bin"

; ======================================================
; Notes
; ======================================================
;
; User settings are stored in:
;
;   %LOCALAPPDATA%\Photomate Pro\
;
; This folder contains:
;
;   config.json
;   supabase_session.bin (removed during uninstall)
;   user_size_limits.json
;   default_size_limits.json
;   garments\
;   garment_resources\
;   logos\
;
; These files are NOT removed during uninstall,
; so user settings and garment data are preserved.
;
; ======================================================