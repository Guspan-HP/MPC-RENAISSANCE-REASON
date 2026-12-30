@echo off
set "DEST=%APPDATA%\Propellerhead Software\Remote"
set "T=%APPDATA%\HP Studio\Turbo"
echo Close Reason and the HP Studio MPC panel before you continue.
pause
if exist "%T%" echo parar> "%T%\parar.txt"
del "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\HP Studio Turbo.bat" 2>nul
del "%APPDATA%\Microsoft\Windows\Start Menu\Programs\HP Studio MPC.lnk" 2>nul
powershell -NoProfile -Command "Remove-Item (Join-Path ([Environment]::GetFolderPath('Desktop')) 'HP Studio MPC.lnk') -ErrorAction SilentlyContinue"
del "%DEST%\Maps\HP Studio\MPC Renaissance*.remotemap"
del "%DEST%\Codecs\Lua Codecs\HP Studio\MPC Renaissance.*"
echo Uninstalled. loopMIDI and Python were left untouched.
pause
