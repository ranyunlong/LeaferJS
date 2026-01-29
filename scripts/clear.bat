@echo off
setlocal enabledelayedexpansion

:: 定义需要扫描的根目录
call :loop "src\leafer"
call :loop "src\draw"
call :loop "src\ui"
call :loop "src\in"

echo [INFO]: Complate!
exit /b

:loop
set "currentDir=%~1"

:: 如果目录不存在则跳过
if not exist "%currentDir%" exit /b

:: 遍历当前目录下的所有文件和文件夹
for /f "tokens=*" %%F in ('dir /b "%currentDir%"') do (
    set "item=%currentDir%\%%F"
    
    :: 判断是否为文件夹
    if exist "!item!\" (
        :: 排除 node_modules 文件夹避免死循环
        if /i "%%F" neq "node_modules" (
            call :loop "!item!"
        )
    ) else (
        :: 判断是否为 package.json
        if /i "%%F" == "package.json" (
            echo [INFO]: Cleaning %currentDir%
            
            :: 删除指定的文件夹
            if exist "%currentDir%\dist"         rd /s /q "%currentDir%\dist"
            if exist "%currentDir%\lib"          rd /s /q "%currentDir%\lib"
            if exist "%currentDir%\types"        rd /s /q "%currentDir%\types"
            if exist "%currentDir%\node_modules" rd /s /q "%currentDir%\node_modules"
        )
    )
)
exit /b