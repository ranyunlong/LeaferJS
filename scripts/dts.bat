@echo off
setlocal enabledelayedexpansion

:: 定义需要扫描的根目录列表
call :loop src\leafer
call :loop src\draw
call :loop src\ui
call :loop src\in

goto :eof

:: --- 递归函数定义 ---
:loop
set "target_dir=%~1"

:: 1. 检查当前目录下是否存在 package.json
if exist "%target_dir%\package.json" (
    echo DTS_PACKAGE=%target_dir%
    :: 执行 rollup 编译
    set "DTS_PACKAGE=%target_dir%"
    call cross-env DTS_PACKAGE=%target_dir% rollup -c
)

:: 2. 遍历子目录进行递归
for /f "delims=" %%i in ('dir /ad /b "%target_dir%"') do (
    set "subdir=%%i"
    
    :: 排除 node_modules 目录
    if /i not "!subdir!"=="node_modules" (
        call :loop "%target_dir%\!subdir!"
    )
)
goto :eof