@echo off
echo ================================================
echo Starting Appium Server with Android SDK paths
echo ================================================
echo.

set ANDROID_HOME=C:\Users\vidya.g.DC\AppData\Local\Android\Sdk
set ANDROID_SDK_ROOT=C:\Users\vidya.g.DC\AppData\Local\Android\Sdk
set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
set PATH=%ANDROID_HOME%\platform-tools;%ANDROID_HOME%\tools;%JAVA_HOME%\bin;%PATH%

echo Environment variables set:
echo ANDROID_HOME=%ANDROID_HOME%
echo ANDROID_SDK_ROOT=%ANDROID_SDK_ROOT%
echo JAVA_HOME=%JAVA_HOME%
echo.
echo Starting Appium Server GUI...
echo.

start "" "C:\Users\vidya.g.DC\AppData\Local\Programs\Appium Server GUI\Appium Server GUI.exe"

echo.
echo Appium Server is starting...
echo Wait for the green "server is running" message, then click Start Server
echo.
echo After Appium Server starts, press any key to run the BDD test...
pause

echo.
echo Running Robot Framework BDD Test...
echo.

robot --outputdir results test\robot_demo_bdd.robot

echo.
echo Test complete! Opening report...
start results\report.html
