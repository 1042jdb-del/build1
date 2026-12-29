# Night Parade // Chore Court — Android APK & PWA Build Kit

This kit wraps your `visual_chore_chart.html` into an installable **Android `.apk`** (via Capacitor) or an offline **Progressive Web App (PWA)**, complete with custom Night Court / Buffy / MCR-themed icons, adaptive monochrome icon, splash screen, service worker, and automated GitHub Actions cloud APK builds.

## First Step (Required for Every Option)
1. Download `visual_chore_chart.html` from the chat canvas.
2. Rename it to `index.html`.
3. Replace `www/index.html` in this folder with that file.

Optional `<head>` tags to verify exist in `www/index.html`:
```html
<meta name="theme-color" content="#09070f">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<link rel="manifest" href="./manifest.json">
<link rel="icon" type="image/svg+xml" href="./icons/crest.svg">
<link rel="apple-touch-icon" href="./icons/apple-touch-icon-180.png">
```

---

## Option A: Build the APK in the Cloud (No Android Studio Required)
Uses the included `.github/workflows/build-apk.yml`:
1. Create a free GitHub repository (public or private).
2. Upload all files/folders from this kit (after replacing `www/index.html`). Make sure the hidden `.github/workflows/build-apk.yml` folder is included.
3. Open the repository's **Actions** tab on GitHub and wait for **Build Android APK** to finish (or click **Run workflow** manually).
4. Download the **`night-parade-chore-court-debug-apk`** artifact zip, unzip it, copy `app-debug.apk` to your Android phone, and tap it to install (allow *Install unknown apps* when prompted).

*Note on JDK/Capacitor versions:* `package.json` installs the latest compatible Capacitor packages with Java 21 in CI. If a future Capacitor major release requires a different JDK version, update `java-version` in `.github/workflows/build-apk.yml`.

---

## Option B: Build the APK Locally (Capacitor + Android Studio)
Prerequisites: **Node.js (LTS)**, **Java JDK**, and **Android Studio** (with Android SDK installed).

**macOS / Linux:**
```bash
chmod +x build-android.sh
./build-android.sh
```

**Windows:**
Double-click `build-android.bat` (or run it in Command Prompt / PowerShell).

**Manual commands:**
```bash
npm install
npx cap add android
npx cap sync android
npx @capacitor/assets generate --android
npx cap open android
```
Inside Android Studio, wait for Gradle sync to finish, then select **Build -> Build Bundle(s) / APK(s) -> Build APK(s)**.
The compiled APK outputs to:
`android/app/build/outputs/apk/debug/app-debug.apk`

For Google Play Store submission, create a release keystore in Android Studio (**Build -> Generate Signed Bundle / APK**) and export an `.aab` instead of a debug `.apk`.

---

## Option C: Instant PWA Install (No APK Needed)
1. Deploy **only the contents of `www/`** to any free HTTPS static host (Netlify Drop, GitHub Pages, Cloudflare Pages, or Vercel).
2. Open the site URL in Chrome on your Android phone.
3. Tap the menu icon (`⋮`) -> **Install app** (or **Add to Home screen**).

---

## Included Assets & Structure
- `www/manifest.json` — Standalone dark-mode Web App Manifest (`#09070f`)
- `www/sw.js` — Offline-first service worker (network-first HTML, cache-first icons)
- `www/icons/` — `icon-192.png`, `icon-512.png`, `icon-maskable-512.png`, `icon-monochrome-512.png`, `apple-touch-icon-180.png`, `favicon-64.png`, `crest.svg`
- `resources/icon.png` (1024x1024) & `resources/splash.png` (2732x2732) — Master assets for `@capacitor/assets`
- `capacitor.config.json` — App ID `com.nightparade.chorecourt`, dark status bar, crimson notification accent (`#e11d48`)
- `package.json`, `build-android.sh`, `build-android.bat`, `.github/workflows/build-apk.yml`

## Quick Tips
- **Refreshing icons or HTML edits later:** Replace `www/index.html`, bump `CACHE_NAME` in `www/sw.js` (e.g., `chore-court-v2`), then run `npm run cap:sync`.
- **Backing up chores:** Use the JSON Export/Import button in the app's Settings before uninstalling or switching between PWA and APK builds (each stores its own `localStorage`).
- **Notifications on Android 13+:** When the app asks for notification permission inside the APK, tap **Allow** so scheduled chore alarms work reliably with the screen off.
