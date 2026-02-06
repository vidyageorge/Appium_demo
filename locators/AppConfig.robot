*** Variables ***
# Appium Configuration Variables
# Contains all configuration for Appium connection and device setup

# Appium Server Configuration
${APPIUM_SERVER}          http://127.0.0.1:4723/wd/hub

# Platform Configuration
${PLATFORM_NAME}          Android
${AUTOMATION_NAME}        UiAutomator2
${DEVICE_NAME}            Android Emulator

# Application Configuration
${APP_PACKAGE}            io.appium.android.apis
${APP_ACTIVITY}           .ApiDemos
${APP_PATH}               ${CURDIR}/../ApiDemos-debug.apk

# Android SDK Configuration
${ANDROID_SDK}            C:\\Users\\vidya.g.DC\\AppData\\Local\\Android\\Sdk
