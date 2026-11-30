@echo off
cd /d "%~dp0"
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $ProgressPreference='SilentlyContinue'; [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; if (!(Test-Path '.runtime/mediamtx.exe')) { New-Item -Force -ItemType Directory .runtime | Out-Null; Invoke-WebRequest -UseBasicParsing 'https://github.com/bluenviron/mediamtx/releases/download/v1.12.3/mediamtx_v1.12.3_windows_amd64.zip' -OutFile .runtime/server.zip; if ((Get-FileHash .runtime/server.zip).Hash -ne 'd87b5080e5d2f2061b0ea6f4b64945d88ecf8053021b6a121a05b53adb57d3bb') {throw 'Download checksum mismatch'}; Expand-Archive -Force .runtime/server.zip .runtime }; Start-Process 'room.html'; & ./.runtime/mediamtx.exe local-windows.yml; exit $LASTEXITCODE"
if errorlevel 1 pause
