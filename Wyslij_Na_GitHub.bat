@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
set REPO=https://github.com/PatrickMonsterr/Sprawa-Dockyard.git

where git >nul 2>nul || (echo [BLAD] Nie ma Gita. Zainstaluj: https://git-scm.com/download/win & pause & exit /b 1)
git lfs version >nul 2>nul || (echo [BLAD] Nie ma Git LFS. Zainstaluj: https://git-lfs.com & pause & exit /b 1)

echo Zamknij Unreal Editor przed wysylka (pliki .uasset musza byc zapisane).
pause

git lfs install
if not exist ".git" git init -b main
git config user.name >nul 2>nul || git config user.name "Patryk Budniok"
git config user.email >nul 2>nul || git config user.email "patrykbudniok@gmail.com"
git config http.postBuffer 524288000

git add .gitattributes
git add -A
set "MSG=Add noir main menu, story intro and pause menu; restyle UI; fix stairs; English game title"
git commit -m "%MSG%" || echo (brak nowych zmian do commita)

git remote get-url origin >nul 2>nul || git remote add origin %REPO%
echo.
echo Wysylanie zmian na GitHuba. Jesli wyskoczy okno logowania GitHuba - zaloguj sie.
git push -u origin main
if errorlevel 1 (echo [BLAD] Push sie nie udal - sprawdz komunikat wyzej. & pause & exit /b 1)
echo.
echo GOTOWE: https://github.com/PatrickMonsterr/Sprawa-Dockyard
pause
