@echo off
setlocal enabledelayedexpansion

:: 检查是否提供参数
if "%~1"=="" goto toggle
if "%~1"=="on" goto enable
if "%~1"=="off" goto disable
goto end

:toggle
    echo.
    echo [单次切换网络状态]
    echo.
    for /f "tokens=2 delims=:" %%i in ('netsh interface show interface ^| findstr /i "有线局域网"') do (
        set interface=%%i
        set interface=!interface:~1!
        for /f "tokens=2 delims=:" %%j in ('netsh interface show interface name="!interface!" ^| findstr /i "已连接"') do (
            echo 关闭网络: !interface!
            netsh interface set interface name="!interface!" admin=disable
        )
        for /f "tokens=2 delims=:" %%k in ('netsh interface show interface name="!interface!" ^| findstr /i "已断开"') do (
            echo 启用网络: !interface!
            netsh interface set interface name="!interface!" admin=enable
        )
    )
    goto end

:enable
    echo.
    echo [永久启用网络]
    echo.
    for /f "tokens=2 delims=:" %%i in ('netsh interface show interface ^| findstr /i "有线局域网"') do (
        set interface=%%i
        set interface=!interface:~1!
        echo 启用网络: !interface!
        netsh interface set interface name="!interface!" admin=enable
    )
    goto end

:disable
    echo.
    echo [永久禁用网络]
    echo.
    for /f "tokens=2 delims=:" %%i in ('netsh interface show interface ^| findstr /i "有线局域网"') do (
        set interface=%%i
        set interface=!interface:~1!
        echo 禁用网络: !interface!
        netsh interface set interface name="!interface!" admin=disable
    )
    goto end

:end
    echo.
    echo 操作完成！
    pause