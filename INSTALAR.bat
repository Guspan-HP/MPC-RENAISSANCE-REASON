@echo off
title HP Studio MPC - instalar
set "DEST=%APPDATA%\Propellerhead Software\Remote"
if not exist "%~dp0Remote\Maps\HP Studio\MPC Renaissance.remotemap" (
  echo Descomprime primero el ZIP completo y vuelve a abrir este archivo.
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
  echo Falta Python 3.12. Se instala ahora, al lado del que ya tengas.
  winget install -e --id Python.Python.3.12
  py -3.12 -c "import tkinter" >nul 2>nul && set PYV=-3.12
)
if not defined PYV (
  echo No se ha podido preparar Python 3.12. Reinicia el PC y vuelve a abrir este archivo.
  pause
  exit /b 1
)
py %PYV% -c "import rtmidi" >nul 2>nul
if errorlevel 1 py %PYV% -m pip install --only-binary :all: python-rtmidi
py %PYV% -c "import rtmidi" >nul 2>nul
if errorlevel 1 (
  echo No se ha podido instalar la libreria MIDI. Comprueba la conexion a internet y repite.
  pause
  exit /b 1
)
xcopy "%~dp0Remote" "%DEST%" /E /I /Y >nul
if errorlevel 1 (
  echo No se han podido copiar los archivos de Reason. Cierra Reason y repite.
  pause
  exit /b 1
)
echo Archivos de Reason copiados.
py %PYV% "%~dp0Turbo\hp_studio_mpc.pyw" --instalar
if errorlevel 1 (
  echo Algo ha fallado. Manda una captura de esta ventana.
  pause
  exit /b 1
)
echo.
echo Hecho. Se abre el panel HP Studio MPC; tambien tienes su icono en el escritorio.
echo Si Reason estaba abierto, cierralo y vuelve a abrirlo.
pause
