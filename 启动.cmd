@echo off
chcp 65001 >nul
cd /d "%~dp0"
where node >nul 2>nul || (echo 需要 Node.js 才能启动本地服务 & pause & exit /b 1)
start "" http://127.0.0.1:8765/
node serve.mjs
