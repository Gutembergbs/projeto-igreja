@echo off
:: Ajuste o caminho abaixo se o seu Android Studio estiver em outro lugar
set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
set PATH=%JAVA_HOME%\bin;%PATH%
set /p versao="Digite o numero da versao (ex: 1.0.1): "
set /p mensagem="O que mudou nessa versao? "

echo.
echo [1/4] Sincronizando arquivos do Capacitor...
call npx cap copy

echo.
echo [2/4] Gerando APK de Release...
cd android
call gradlew assembleDebug
cd ..

echo.
echo [3/4] Enviando codigo para o GitHub...
git add .
git commit -m "Build versao %versao%: %mensagem%"
git push origin main

echo.
echo [4/4] Processo concluido! 
echo O APK foi gerado em: android\app\build\outputs\apk\release\app-release.apk
echo.
pause