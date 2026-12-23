@echo off
setlocal
cd /d %~dp0wws
powershell -NoProfile -ExecutionPolicy Bypass -Command "foreach ($f in @('SurfaceTabletMode/app.ico','SurfaceTabletMode/app-icon.png','SurfaceTabletMode/Assets/avatar.jpg')) { [IO.File]::WriteAllBytes($f, [Convert]::FromBase64String((Get-Content \"$f.b64\" -Raw))) }"
if errorlevel 1 exit /b 1
powershell -NoProfile -ExecutionPolicy Bypass -File make-icon.ps1
dotnet --list-sdks
dotnet publish SurfaceTabletMode\SurfaceTabletMode.csproj -c Release -r win-x64 -p:Platform=x64 --self-contained true -o publish
if errorlevel 1 exit /b 1
if not exist publish\WindowsWorkspace.exe exit /b 1
if not exist publish\resources.pri exit /b 1
choco install innosetup -y --no-progress
if errorlevel 1 exit /b 1
"%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe" installer.iss
if errorlevel 1 exit /b 1
if not exist output\WindowsWorkspaceSettings-Setup-3.1.75.exe exit /b 1
mkdir ..\build\Release\x64 2>nul
copy /y output\WindowsWorkspaceSettings-Setup-3.1.75.exe ..\build\Release\WindowsWorkspaceSettings-Setup-3.1.75.exe
copy /y output\WindowsWorkspaceSettings-Setup-3.1.75.exe ..\build\Release\x64\ep_setup.exe
dir ..\build\Release\WindowsWorkspaceSettings-Setup-3.1.75.exe
exit /b 0
