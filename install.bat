@echo off
chcp 65001 >nul
setlocal
set "SRC=%~dp0Russian"
set "MODS_DIR=%USERPROFILE%\Documents\My Games\Cave Story+\mods"
set "MODS_TXT=%MODS_DIR%\mods.txt"

tasklist /FI "IMAGENAME eq CaveStory+.exe" 2>nul | find /I "CaveStory+.exe" >nul
if not errorlevel 1 (
  echo Игра Cave Story+ запущена. Закройте её и запустите установщик снова.
  pause
  exit /b 1
)

if not exist "%SRC%\ArmsItem.tsc" (
  echo Ошибка: рядом с install.bat нет папки Russian.
  pause
  exit /b 1
)

if not exist "%MODS_DIR%" mkdir "%MODS_DIR%"

if exist "%MODS_DIR%\Russian" rmdir /S /Q "%MODS_DIR%\Russian"

echo Копирование файлов локализации...
xcopy "%SRC%" "%MODS_DIR%\Russian" /E /I /Y /Q >nul
if errorlevel 1 (
  echo Ошибка при копировании файлов.
  pause
  exit /b 1
)

if exist "%MODS_TXT%" (
  findstr /X /C:"+ Russian" "%MODS_TXT%" >nul 2>&1
  if errorlevel 1 echo + Russian>>"%MODS_TXT%"
) else (
  echo + Russian>"%MODS_TXT%"
)

echo.
echo Готово. Запустите Cave Story+ и выберите русский язык в настройках.
echo Если игра уже была настроена на русский, просто запустите её.
echo.
pause
