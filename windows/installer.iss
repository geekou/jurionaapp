#ifndef AppVersion
  #error Set AppVersion when compiling the installer.
#endif

[Setup]
AppId=Juriona.Workspace
AppName=Juriona
AppVersion={#AppVersion}
DefaultDirName={localappdata}\Programs\Juriona
DisableProgramGroupPage=yes
UninstallDisplayIcon={app}\jurionaapp.exe
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.17763
PrivilegesRequired=lowest
SetupIconFile=runner\resources\app_icon.ico
OutputDir=..\dist
OutputBaseFilename=juriona-windows-x64-setup
WizardStyle=modern
Compression=lzma2
SolidCompression=yes
CloseApplications=yes

[Files]
Source: "..\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\Juriona"; Filename: "{app}\jurionaapp.exe"; WorkingDir: "{app}"

[Run]
Filename: "{app}\jurionaapp.exe"; Description: "{cm:LaunchProgram,Juriona}"; Flags: nowait postinstall skipifsilent
