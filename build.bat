@echo off
cd /d "%~dp0"
call npm install || goto err
call npx electron-builder --win portable || goto err
echo.
echo DONE: dist\Messenger.exe
pause
exit /b
:err
echo ERROR - see messages above
pause
