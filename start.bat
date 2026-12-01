@echo off
REM Startar konsultsystemet (Windows). Stoppa med Ctrl+C.
cd /d "%~dp0"
where uv >nul 2>nul
if errorlevel 1 (
  echo Installerar uv ...
  powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
  set "PATH=%USERPROFILE%\.local\bin;%PATH%"
)
REM Om uv har uppdaterat Python kan den gamla miljon peka pa en mapp som inte finns. Skapa da en ny.
if exist ".venv\Scripts\python.exe" (
  ".venv\Scripts\python.exe" -c "" >nul 2>nul
  if errorlevel 1 (
    echo Python-miljon ar inaktuell ^(Python har uppdaterats^) - skapar en ny ...
    rmdir /s /q .venv
  )
)
uv run python manage.py starta %*
pause
