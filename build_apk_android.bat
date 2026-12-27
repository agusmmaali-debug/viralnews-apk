@echo off
chcp 65001 >nul
echo ===============================================================
echo   BUILD APK ANDROID LOKAL - ViralNews Reel Studio
echo   Package ID: com.viralnews.reelstudio
echo ===============================================================
echo.
if not exist "index.html" (
    echo [ERROR] File index.html tidak ditemukan di folder ini!
    echo Silakan klik "Download index.html" terlebih dahulu dan taruh di folder yang sama.
    pause
    exit /b
)
where npm >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Node.js belum terpasang! Install dulu dari https://nodejs.org
    pause
    exit /b
)
mkdir www 2>nul
copy /Y index.html www\index.html >nul
if not exist "package.json" (
    call npm init -y
    call npm install @capacitor/core @capacitor/cli @capacitor/android
    call npx cap init "ViralNews Reel Studio" "com.viralnews.reelstudio" --web-dir www
    call npx cap add android
)
call npx cap sync android
echo.
echo [SIAP] Membuka Android Studio / Menjalankan Gradle Build...
if exist "android\gradlew.bat" (
    cd android
    call gradlew.bat assembleDebug
    if exist "app\build\outputs\apk\debug\app-debug.apk" (
        copy /Y "app\build\outputs\apk\debug\app-debug.apk" "..\ViralNewsReelStudio.apk" >nul
        echo.
        echo [SUKSES] File APK siap dipasang di HP Android: ViralNewsReelStudio.apk
    ) else (
        echo [INFO] Jalankan "npx cap open android" lalu Build APK lewat Android Studio.
    )
)
pause
