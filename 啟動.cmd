@echo off
chcp 65001 >nul
cd /d "%~dp0"
set "PORT=8770"
set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY where python >nul 2>nul && set "PY=python"
if not defined PY (
  echo 找不到 Python。請改用 Chrome 或 Edge 直接開啟 index.html。
  pause
  exit /b 1
)
echo 紐約日常：http://localhost:%PORT%/
echo 玩完把這個視窗關掉就好。
start "" /b powershell -NoProfile -Command "Start-Sleep -Milliseconds 1500; Start-Process 'http://localhost:%PORT%/'"
%PY% -m http.server %PORT% --bind 127.0.0.1
pause
