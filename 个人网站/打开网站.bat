@echo off
start chrome index.html
if errorlevel 1 start firefox index.html
if errorlevel 1 start edge index.html
if errorlevel 1 echo 无法自动打开浏览器，请手动打开index.html文件