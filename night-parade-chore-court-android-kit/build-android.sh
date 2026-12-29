#!/usr/bin/env bash
set -euo pipefail

if grep -q "night-parade-placeholder" www/index.html; then
  echo "[STOP] Replace www/index.html with your downloaded visual_chore_chart.html first."
  exit 1
fi
echo "[OK] Real www/index.html detected."

command -v node >/dev/null 2>&1 || { echo "[STOP] Node.js (LTS) is required."; exit 1; }
command -v npm >/dev/null 2>&1 || { echo "[STOP] npm is required."; exit 1; }

echo "-> Installing Capacitor dependencies..."
npm install

if [ ! -d "android" ]; then
  echo "-> Generating Android project..."
  npx cap add android
fi

echo "-> Syncing web files into Android project..."
npx cap sync android

echo "-> Generating Android launcher icons & splash screen from resources/..."
npx @capacitor/assets generate --android || echo "[WARN] Icon generation skipped; you can run 'npm run cap:assets' later."

if [ -n "${ANDROID_HOME:-}" ] || [ -n "${ANDROID_SDK_ROOT:-}" ]; then
  echo "-> Compiling debug APK with Gradle..."
  chmod +x android/gradlew
  (cd android && ./gradlew assembleDebug)
  echo ""
  echo "DONE! Your APK is at:"
  echo "  android/app/build/outputs/apk/debug/app-debug.apk"
else
  echo ""
  echo "Android SDK env var not set; open the project in Android Studio:"
  echo "  npx cap open android"
fi
