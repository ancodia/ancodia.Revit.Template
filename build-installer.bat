@echo off
setlocal enabledelayedexpansion

set PROJECT=Ancodia.Revit.Template.csproj
set VERSIONS=2024 2025 2026 2027

:: ── Read version from Ancodia.Revit.Template.versions.json ───────────────────
for /f "usebackq tokens=*" %%L in ("Ancodia.Revit.Template.versions.json") do (
    set "line=%%L"
    echo !line! | findstr /c:"\"template\"" >nul && (
        for /f "tokens=2 delims=:," %%V in ("!line!") do set "ver=%%~V"
    )
)
set "ver=!ver: =!"
set "ver=!ver:"=!"

echo Version read from Ancodia.Revit.Template.versions.json: !ver!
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
