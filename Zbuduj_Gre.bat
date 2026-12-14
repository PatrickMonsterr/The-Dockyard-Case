@echo off
chcp 65001 >nul
echo ============================================
echo   The Dockyard Case - budowanie gry (Shipping)
echo   Wynik: C:\Users\patry\Documents\GRA
echo   To potrwa kilka-kilkanascie minut...
echo ============================================
set "UE=C:\Program Files\Epic Games\UE_5.8"
set "PROJ=%~dp0PROJEKT_ROOM.uproject"
if not exist "%~dp0Saved\Logs" mkdir "%~dp0Saved\Logs"
call "%UE%\Engine\Build\BatchFiles\RunUAT.bat" BuildCookRun -project="%PROJ%" -noP4 -platform=Win64 -clientconfig=Shipping -cook -map=/Game/DetectiveOffice/Levels/L_DetectiveOffice -stage -pak -archive -archivedirectory="C:\Users\patry\Documents\GRA" -nocompile -nocompileeditor -installed -utf8output -unrealexe="%UE%\Engine\Binaries\Win64\UnrealEditor-Cmd.exe" > "%~dp0Saved\Logs\Zbuduj_Gre_log.txt" 2>&1
if %ERRORLEVEL%==0 (
  echo.
  echo GOTOWE! Gra jest w C:\Users\patry\Documents\GRA\Windows
) else (
  echo.
  echo BLAD budowania - log: Saved\Logs\Zbuduj_Gre_log.txt
)
pause
