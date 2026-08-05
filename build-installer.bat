@echo off
setlocal enabledelayedexpansion

set PROJECT=Ancodia.Revit.Template.csproj
set VERSIONS=2024 2025 2026 2027

:: ── Read version via MSBuild's evaluated _TemplateVersion property ───────────
:: (single source of truth: Directory.Build.targets parses the .versions.json)
for /f "usebackq tokens=*" %%V in (`dotnet build -getProperty:_TemplateVersion %PROJECT% -nologo -v:quiet`) do set "ver=%%V"

echo Version read from %PROJECT% (_TemplateVersion): !ver!
echo.

echo Building all Revit versions...
echo.

for %%V in (%VERSIONS%) do (
    echo Building Release-%%V...
    msbuild %PROJECT% /t:Restore /p:Configuration=Release-%%V /v:minimal /nologo
    if errorlevel 1 goto :error

    msbuild %PROJECT% /t:Build /p:Configuration=Release-%%V /v:minimal /nologo
    if errorlevel 1 goto :error
    echo.
)

echo.
echo Building installer...
"C:\Program Files (x86)\Inno Setup 6\ISCC.exe" /DMyAppVersion=!ver! "installer\Ancodia.Revit.Template.iss"
if errorlevel 1 goto :error

echo.
echo SUCCESS! Installer at: output\Ancodia.Revit.Template-!ver!-setup.exe
goto :end

:error
echo.
echo BUILD FAILED!
exit /b 1

:end
