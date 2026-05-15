@echo off
REM ── My Projects Dashboard Launcher ──
REM Double-click this file to open the app in Chrome as a standalone PWA window.

set APP_URL=https://my-projects-dashboard.vercel.app

REM Try to open as Chrome App (standalone window, no browser UI)
if exist "C:\Program Files\Google\Chrome\Application\chrome.exe" (
  start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" --app="%APP_URL%"
  goto :done
)

REM Try x86 path
if exist "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe" (
  start "" "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe" --app="%APP_URL%"
  goto :done
)

REM Try Edge as fallback
if exist "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" (
  start "" "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --app="%APP_URL%"
  goto :done
)

REM Fallback to default browser
start "" "%APP_URL%"

:done
