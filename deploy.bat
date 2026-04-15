@echo off
echo ========================================
echo   Aigle d'Or Madagascar - Deploiement
echo ========================================
echo.

REM Configuration des chemins
set PROJECT_DIR=D:\AigleDor
set TOMCAT_WEBAPPS=C:\xampp\tomcat\webapps
set WAR_NAME=Aigle_dor.war
set DEPLOY_NAME=aigle_dor.war

echo [1/5] Nettoyage du projet...
cd /d "%PROJECT_DIR%"
call mvn clean
if %errorlevel% neq 0 (
    echo ERREUR: Le nettoyage Maven a echoue!
    pause
    exit /b %errorlevel%
)
echo Nettoyage termine.
echo.

echo [2/5] Compilation et packaging du projet...
call mvn package
if %errorlevel% neq 0 (
    echo ERREUR: La compilation a echoue!
    pause
    exit /b %errorlevel%
)
echo Compilation reussie.
echo.

echo [4/5] Deploiement de l'application...
REM Suppression de l'ancienne application si elle existe
if exist "%TOMCAT_WEBAPPS%\%DEPLOY_NAME%" (
    echo Suppression de l'ancienne version...
    del /f /q "%TOMCAT_WEBAPPS%\%DEPLOY_NAME%"
)
if exist "%TOMCAT_WEBAPPS%\aigle_dor" (
    echo Suppression de l'ancien dossier decompresse...
    rmdir /s /q "%TOMCAT_WEBAPPS%\aigle_dor"
)

REM Copie du nouveau WAR
echo Copie du nouveau fichier WAR...
copy "%PROJECT_DIR%\target\%WAR_NAME%" "%TOMCAT_WEBAPPS%\%DEPLOY_NAME%"
if %errorlevel% neq 0 (
    echo ERREUR: La copie du fichier WAR a echoue!
    pause
    exit /b %errorlevel%
)
echo Fichier WAR copie avec succes.
echo.

echo ========================================
echo   Deploiement termine avec succes!
echo ========================================
echo.
echo Application disponible a l'adresse:
echo http://localhost:8080/aigle_dor/home.jsp
echo.
echo Pour verifier les logs:
echo C:\xampp\tomcat\logs\catalina.log
echo.
pause