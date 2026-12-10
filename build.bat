@echo off
mkdir www
copy index.html www\index.html
copy manifest.json www\manifest.json
call npm init -y
call npm install @capacitor/core @capacitor/cli @capacitor/android
call npx cap init "SapsanSimulator" "com.sapsan.train.simulator" --web-dir=www
call npx cap add android
cd android
call gradlew.bat bundleRelease
echo Готово! Файл для Google Play находится в android\app\build\outputs\bundle\release\app-release.aab
pause
