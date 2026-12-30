@echo off
title HP Studio MPC - install
set "DEST=%APPDATA%\Propellerhead Software\Remote"
if not exist "%~dp0Remote\Maps\HP Studio\MPC Renaissance.remotemap" (
  echo Extract the whole ZIP first, then open this file again.
  pause
  exit /b 1
)
set PYV=
for %%V in (3.12 3.11 3.10 3.9) do (
  if not defined PYV (
    py -%%V -c "import tkinter" >nul 2>nul && set PYV=-%%V
  )
)
if not defined PYV (
  echo Python 3.12 is missing. Installing it now, next to any other version you have.
  winget install -e --id Python.Python.3.12
  py -3.12 -c "import tkinter" >nul 2>nul && set PYV=-3.12
)
if not defined PYV (
  echo Could not set up Python 3.12. Restart the PC and open this file again.
  pause
  exit /b 1
)
py %PYV% -c "import rtmidi" >nul 2>nul
if errorlevel 1 py %PYV% -m pip install --only-binary :all: python-rtmidi
py %PYV% -c "import rtmidi" >nul 2>nul
if errorlevel 1 (
  echo Could not install the MIDI library. Check your internet connection and try again.
  pause
  exit /b 1
)
xcopy "%~dp0Remote" "%DEST%" /E /I /Y >nul
if errorlevel 1 (
  echo Could not copy the Reason files. Close Reason and try again.
  pause
  exit /b 1
)
echo Reason files copied.
py %PYV% "%~dp0Turbo\hp_studio_mpc.pyw" --instalar
if errorlevel 1 (
  echo Something went wrong. The messages above say what.
  pause
  exit /b 1
)
echo.
echo Done. The HP Studio MPC panel opens now; its icon is also on your desktop.
echo If Reason was open, close it and open it again.
pause
