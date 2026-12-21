@echo off
chcp 65001 >nul
setlocal
set "MODS_DIR=%USERPROFILE%\Documents\My Games\Cave Story+\mods"
set "MODS_TXT=%MODS_DIR%\mods.txt"

tasklist /FI "IMAGENAME eq CaveStory+.exe" 2>nul | find /I "CaveStory+.exe" >nul
if not errorlevel 1 (
  echo Игра Cave Story+ запущена. Закройте её и запустите удаление снова.
  pause
  exit /b 1
)

if exist "%MODS_DIR%\Russian" (
  rmdir /S /Q "%MODS_DIR%\Russian"
  echo Папка Russian удалена.
) else (
  echo Папка Russian не найдена.
)

if exist "%MODS_TXT%" (
  findstr /V /X /C:"+ Russian" "%MODS_TXT%" > "%MODS_TXT%.tmp"
  move /Y "%MODS_TXT%.tmp" "%MODS_TXT%" >nul
  echo Строка "+ Russian" удалена из mods.txt.
)

echo.
echo Локализация удалена. Сохранения и настройки игры не затронуты.
echo.
pause
