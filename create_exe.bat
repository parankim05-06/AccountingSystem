@echo off
echo ====================================
echo   DAPAS Executable Packaging Script
echo ====================================

rem 1. Compile the app
call build.bat
if errorlevel 1 goto error

rem 2. Prepare distribution folder
if not exist dist mkdir dist
if not exist dist\lib mkdir dist\lib
copy lib\*.jar dist\lib\ >nul

rem 3. Build the Runnable JAR
jar --create --file dist\DAPAS.jar --main-class Main -C bin .

echo.
echo Packaging as Native Windows Executable (.exe)...
if exist output rmdir /s /q output

rem 4. Create standalone EXE using jpackage
jpackage --name DAPAS ^
  --input dist ^
  --main-jar DAPAS.jar ^
  --main-class Main ^
  --type app-image ^
  --dest output ^
  --icon src\ledger-icon.ico ^
  --java-options "--enable-native-access=ALL-UNNAMED"

if errorlevel 1 goto error

echo.
echo ==========================================================
echo SUCCESS! Your application executable has been created.
echo Check the 'output\DAPAS' folder.
echo You can copy that folder anywhere and run DAPAS.exe!
echo ==========================================================
goto end

:error
echo.
echo Packaging failed. Please check the error messages above.

:end
pause
