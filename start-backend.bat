@echo off
echo 正在启动音乐云后端服务...
cd /d "%~dp0backend"
call mvn spring-boot:run
pause