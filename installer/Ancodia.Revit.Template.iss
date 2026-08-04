; MyAppVersion is supplied via /DMyAppVersion=<version>, set by build-installer.bat
; from the "template" value in Ancodia.Revit.Template.versions.json.
#define Repository      "..\."
#define MyAppName       "Ancodia.Revit.Template"
#define MyAppPublisher  "ancodia"
#define MyAppURL        "https://dregan.dev"

#define RevitAppName      "Ancodia.Revit.Template"
#define RevitAddinFolder  "{commonappdata}\Autodesk\Revit\Addins"
#define Revit2027AddinDir "{commonpf64}\Autodesk\Revit\Addins\2027\"
#define RevitFolder24     RevitAddinFolder+"\2024\"+RevitAppName
#define RevitAddin24      RevitAddinFolder+"\2024\"
#define RevitFolder25     RevitAddinFolder+"\2025\"+RevitAppName
#define RevitAddin25      RevitAddinFolder+"\2025\"
#define RevitFolder26     RevitAddinFolder+"\2026\"+RevitAppName
#define RevitAddin26      RevitAddinFolder+"\2026\"
#define RevitFolder27     Revit2027AddinDir+RevitAppName
#define RevitAddin27      Revit2027AddinDir

[Setup]
AppId=C1D2E3F4-A5B6-4789-CDEF-012345678901
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={commonpf64}\{#MyAppName}
DisableDirPage=yes
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
DisableWelcomePage=no
OutputDir={#Repository}\output
OutputBaseFilename={#RevitAppName}-{#MyAppVersion}-setup
Compression=lzma
SolidCompression=yes
ChangesAssociations=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Components]
Name: revit24; Description: Addin for Autodesk Revit 2024;  Types: full
Name: revit25; Description: Addin for Autodesk Revit 2025;  Types: full
Name: revit26; Description: Addin for Autodesk Revit 2026;  Types: full
Name: revit27; Description: Addin for Autodesk Revit 2027;  Types: full

[Files]
Source: "{#Repository}\output\Release-2024\*.dll"; Excludes: "RevitAPI.dll,RevitAPIUI.dll,AdWindows.dll,UIFramework.dll"; DestDir: "{#RevitFolder24}"; Flags: ignoreversion; Components: revit24
Source: "{#Repository}\src\Ancodia.Revit.Template.addin"; DestDir: "{#RevitAddin24}"; Flags: ignoreversion; Components: revit24

Source: "{#Repository}\output\Release-2025\*.dll"; Excludes: "RevitAPI.dll,RevitAPIUI.dll,AdWindows.dll,UIFramework.dll"; DestDir: "{#RevitFolder25}"; Flags: ignoreversion; Components: revit25
Source: "{#Repository}\src\Ancodia.Revit.Template.addin"; DestDir: "{#RevitAddin25}"; Flags: ignoreversion; Components: revit25

Source: "{#Repository}\output\Release-2026\*.dll"; Excludes: "RevitAPI.dll,RevitAPIUI.dll,AdWindows.dll,UIFramework.dll"; DestDir: "{#RevitFolder26}"; Flags: ignoreversion; Components: revit26
Source: "{#Repository}\src\Ancodia.Revit.Template.addin"; DestDir: "{#RevitAddin26}"; Flags: ignoreversion; Components: revit26

Source: "{#Repository}\output\Release-2027\*.dll"; Excludes: "RevitAPI.dll,RevitAPIUI.dll,AdWindows.dll,UIFramework.dll"; DestDir: "{#RevitFolder27}"; Flags: ignoreversion; Components: revit27
Source: "{#Repository}\src\Ancodia.Revit.Template.addin"; DestDir: "{#RevitAddin27}"; Flags: ignoreversion; Components: revit27
