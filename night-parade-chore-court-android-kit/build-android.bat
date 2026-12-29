@echo off
setlocal enabledelayedexpansion

findstr /C:"night-parade-placeholder" www\index.html >nul 2>&1
if %ERRORLEVEL%==0 (
  echo [STOP] Replace www\index.html with your downloaded visual_chore_chart.html first.
  exit /b 1
)

where node >nul 2>&1
if errorlevel 1 (
  echo [STOP] Install Node.js LTS first.
  exit /b 1
)

echo -^> Installing Capacitor dependencies...
call npm install
if errorlevel 1 exit /b 1

if not exist android (
  echo -^> Generating Android project...
  call npx cap add android
  if errorlevel 1 exit /b 1
)

echo -^> Syncing web files into Android project...
call npx cap sync android
if errorlevel 1 exit /b 1

echo -^> Generating Android icons and splash screen...
call npx @capacitor/assets generate --android

if defined ANDROID_HOME (
  echo -^> Building debug APK...
  pushd android
  call gradlew.bat assembleDebug
  popd
  echo.
  echo DONE! APK path: android\app\build\outputs\apk\debug\app-debug.apk
) else (
  echo.
  echo Next step: run "npx cap open android" to compile inside Android Studio.
)
