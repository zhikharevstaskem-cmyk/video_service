@echo off
cd /d "%~dp0"
if not exist "local-windows.yml" (
  echo Extract the entire ZIP archive first, then run start-windows.cmd from the extracted folder.
  pause
  exit /b 1
)
echo Preparing the local video server...
echo Teacher: http://127.0.0.1:8889/live/lesson/publish
echo Student: http://127.0.0.1:8889/live/lesson/
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $ProgressPreference='SilentlyContinue'; [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; if (!(Test-Path '.runtime/mediamtx.exe')) { New-Item -Force -ItemType Directory .runtime | Out-Null; Invoke-WebRequest -UseBasicParsing 'https://github.com/bluenviron/mediamtx/releases/download/v1.12.3/mediamtx_v1.12.3_windows_amd64.zip' -OutFile .runtime/server.zip; if ((Get-FileHash .runtime/server.zip).Hash -ne 'd87b5080e5d2f2061b0ea6f4b64945d88ecf8053021b6a121a05b53adb57d3bb') {throw 'Download checksum mismatch'}; Expand-Archive -Force .runtime/server.zip .runtime }; try { Start-Process -FilePath (Resolve-Path -LiteralPath './room.html').Path } catch { Write-Warning 'Open the teacher link printed above once the server starts.' }; & ./.runtime/mediamtx.exe local-windows.yml; exit $LASTEXITCODE"
if errorlevel 1 pause
