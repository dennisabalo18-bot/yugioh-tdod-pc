@echo off
setlocal
cd /d "%~dp0"
rem Solo ASCII y CRLF: con chcp 65001 y tildes, o con finales LF, cmd lee mal el archivo (issue de un jugador, 2026-11-30)
set "ISO=%~1"
if not "%ISO%"=="" goto tengo
for %%f in (*.iso Game\*.iso) do set "ISO=%%f"
if not "%ISO%"=="" goto tengo
echo No encontre ninguna ISO.
echo Arrastra la ISO de Yu-Gi-Oh! The Dawn of Destiny (Xbox, version europea) sobre este archivo,
echo o copiala a esta carpeta y volve a abrirlo.
echo.
echo No ISO found. Drag the Yu-Gi-Oh! The Dawn of Destiny ISO (Xbox, European version)
echo onto this file, or copy it to this folder and open this file again.
pause
exit /b 1

:tengo
dir /s /b "Game\default.xbe" >nul 2>&1
if errorlevel 1 goto extraer
echo Ya hay un juego en la carpeta Game. Si queres reinstalarlo, vaciala primero.
echo There is already a game in the Game folder. To reinstall it, empty that folder first.
pause
exit /b 0

:extraer
echo Extrayendo / Extracting "%ISO%" ...
"Herramientas\extract-xiso\extract-xiso.exe" -d "Game" -x "%ISO%"
dir /s /b "Game\default.xbe" >nul 2>&1
if errorlevel 1 goto mal
echo.
echo Listo. Ya podes abrir Configuracion.exe y jugar. La ISO ya no hace falta.
echo Done. You can now open Configuracion.exe and play. The ISO is no longer needed.
pause
exit /b 0

:mal
echo.
echo No se pudo extraer el juego. Es la ISO de Yu-Gi-Oh! The Dawn of Destiny de Xbox?
echo The game could not be extracted. Is it the Xbox Yu-Gi-Oh! The Dawn of Destiny ISO?
pause
exit /b 1
