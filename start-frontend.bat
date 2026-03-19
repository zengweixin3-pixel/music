@echo off
echo 正在启动音乐云前端服务...
cd /d "%~dp0frontend"
call npm start
pause