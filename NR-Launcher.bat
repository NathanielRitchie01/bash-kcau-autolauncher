@echo off
title XXX XXX AUTO KIOSK LOADER - Nathaniel Ritchie
color 0F



echo.
echo ================================================================================
echo                    XXX XXX AUTO LAUNCHER - KIOSK MODE
echo ================================================================================
echo.
echo  Closing Chrome and loading new Chrome tab in kiosk mode to XXX:
echo  https://www.google.com
echo.
echo  xxxxxmeans there is hidden stuffxxxxxxxxxxxxxx.
echo.
echo ================================================================================
echo      !!  TO EXIT KIOSK MODE: CONNECT KEYBOARD AND TYPE ALT+F4 TO CLOSE  !!     
echo ================================================================================
echo.
echo  Made by Nathaniel Ritchie - Reach out! 
echo.
echo  Auto-close in 5 seconds...
timeout /t 5
REM The overall purpose of this code it to ensure that we load the browser to the load balancer in addition to correct settings for usage.
REM This prevents users from pinch to zoom, change settings, launch incorrect apps without permission.
REM This will be autoloaded upon launching of computers - only way to exit is connect to keyboard and select Alt+F4.
REM We are not wanting computers to connect to another other apps. Proxies have been disabled on all XXX and XXX.

taskkill /F /IM chrome.exe >nul 2>&1
timeout /t 2 /nobreak >nul

echo  Chrome closed successfully.
echo  Launching kiosk mode...
echo.

REM I donot know where the files for chrome are kept on every one of these comptuers and ChatGPT said these are the most common
if exist "C:\Program Files\Google\Chrome\Application\chrome.exe" (
    start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" --kiosk --no-first-run --disable-session-crashed-bubble --disable-infobars --disable-pinch --overscroll-history-navigation=0 "https://www.google.com"
    goto :success
)

if exist "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe" (
    start "" "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe" --kiosk --no-first-run --disable-session-crashed-bubble --disable-infobars --disable-pinch --overscroll-history-navigation=0 "https://www.google.com"
    goto :success
)

if exist "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe" (
    start "" "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe" --kiosk --no-first-run --disable-session-crashed-bubble --disable-infobars --disable-pinch --overscroll-history-navigation=0 "https://www.google.com"
    goto :success
)
echo  ERROR: Chrome not found! Please install Google Chrome.
pause
exit

:success
echo  It's Show Time! Chrome found and now going into Kiosk Mode. 
exit
