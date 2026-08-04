@echo off
setlocal

set PROJECT=ancodia.Revit.Template.csproj
set VERSIONS=2024 2025 2026 2027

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
"C:\Program Files (x86)\Inno Setup 6\ISCC.exe" "installer\ancodia.Revit.Template.iss"
if errorlevel 1 goto :error

echo.
echo SUCCESS! Installer at: output\ancodia.Revit.Template-1.0.0-setup.exe
goto :end

:error
echo.
echo BUILD FAILED!
exit /b 1

:end
