@echo off
REM filepath: c:\Users\金盼\Desktop\兴趣\cmd\下载.cmd
setlocal enabledelayedexpansion

:: 设置默认下载路径
set "DOWNLOAD_PATH=%USERPROFILE%\Downloads"

:: 检查用户是否输入了下载地址
if "%~1"=="" (
    echo 请输入下载地址！
    exit /b
)

:INPUT_DOWNLOADER
echo 请选择下载工具：
echo 1. 迅雷
echo 2. IDM
echo 3. Aria2
choice /M "请选择 (1-3): " /N /C 123
echo.

if errorlevel 3 (
    set "DOWNLOADER=Aria2"
) else if errorlevel 2 (
    set "DOWNLOADER=IDMan"
) else (
    set "DOWNLOADER=Thunder"
)

:: 检查用户是否输入了自定义下载路径
if not "%~3"=="" (
    set "DOWNLOAD_PATH=%~3"
)

:: 处理路径中的空格
set "DOWNLOAD_PATH=!DOWNLOAD_PATH!"

:: 根据下载工具执行下载命令
if /i "%DOWNLOADER%"=="Thunder" (
    :: 调用迅雷下载
    echo 使用迅雷下载: "%~1" 到 "%DOWNLOAD_PATH%"
    start "" "C:\Program Files (x86)\Thunder Network\Thunder\Program\ThunderStart.exe" /url:"%~1" /path:"%DOWNLOAD_PATH%"
) else if /i "%DOWNLOADER%"=="IDMan" (
    :: 调用IDM下载
    echo 使用IDM下载: "%~1" 到 "%DOWNLOAD_PATH%"
    start "" "C:\Program Files (x86)\Internet Download Manager\IDMan.exe" /d "%~1" /p "%DOWNLOAD_PATH%" /n
) else if /i "%DOWNLOADER%"=="Aria2" (
    :: 调用Aria2下载
    echo 使用Aria2下载: "%~1" 到 "%DOWNLOAD_PATH%"
    aria2c --dir="%DOWNLOAD_PATH%" --out="%~n1" "%~1"
)

:: 下载完成提示音
echo 下载任务已启动，请检查下载工具界面。
timeout /t 2 /nobreak >nul
powershell -c (New-Object Media.SoundPlayer "C:\Windows\Media\Alarm01.wav").PlaySync();

endlocal
exit /b