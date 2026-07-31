@echo off
setlocal
cd /d "%~dp0"

echo ========================================
echo up2245302 - Flutter launcher
echo ========================================
echo.

set "FLUTTER_CMD="
for /f "delims=" %%F in ('where flutter 2^>nul') do if not defined FLUTTER_CMD set "FLUTTER_CMD=%%F"
if not defined FLUTTER_CMD if exist "C:\flutter\flutter\bin\flutter.bat" set "FLUTTER_CMD=C:\flutter\flutter\bin\flutter.bat"
if not defined FLUTTER_CMD if exist "C:\flutter\bin\flutter.bat" set "FLUTTER_CMD=C:\flutter\bin\flutter.bat"

if not defined FLUTTER_CMD (
  echo ERROR: Flutter was not found in PATH or in the usual C:\flutter folders.
  echo Expected example: C:\flutter\flutter\bin\flutter.bat
  pause
  exit /b 1
)

echo Flutter: %FLUTTER_CMD%
call "%FLUTTER_CMD%" config --enable-web >nul
if errorlevel 1 goto :error

call "%FLUTTER_CMD%" pub get
if errorlevel 1 goto :error

echo.
echo Starting the application in Microsoft Edge...
call "%FLUTTER_CMD%" run -d edge
if errorlevel 1 goto :error

goto :end

:error
echo.
echo The application could not be started. Review the error above.
pause
exit /b 1

:end
endlocal
