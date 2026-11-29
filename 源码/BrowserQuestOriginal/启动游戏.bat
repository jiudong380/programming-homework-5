@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ============================================
echo   BrowserQuest 本地启动
echo   服务端 http://localhost:8000
echo   客户端 http://localhost:8080
echo ============================================

if not exist "node_modules" (
    echo [1/2] 首次运行，正在安装依赖...
    call "runtime\npm.cmd" install --registry=https://registry.npmmirror.com
)

echo [2/2] 启动服务端和客户端...
start "BrowserQuest 服务端(8000)" cmd /k ""%~dp0runtime\node.exe" server\js\main.js"
timeout /t 2 /nobreak >nul
start "BrowserQuest 客户端(8080)" cmd /k ""%~dp0runtime\node.exe" tools\serve-client.js"
timeout /t 3 /nobreak >nul
start "" http://localhost:8080/index.html

echo.
echo 已打开浏览器。关闭两个黑色命令行窗口即可停止服务。
pause
