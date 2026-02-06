*** Settings ***
Documentation     Base Page with common setup and configuration
Library           AppiumLibrary
Resource          ../locators/AppConfig.robot


*** Keywords ***
Open Application On Device
    [Documentation]    Opens the application on Android emulator
    Open Application
    ...    remote_url=${APPIUM_SERVER}
    ...    platformName=${PLATFORM_NAME}
    ...    automationName=${AUTOMATION_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    app=${APP_PATH}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    noReset=false
    ...    androidInstallPath=${ANDROID_SDK}

Close Application On Device
    [Documentation]    Closes the application
    Close Application

Scroll To Text Element
    [Arguments]    ${text}
    [Documentation]    Scrolls to find an element by text
    ${scrollable}=    Set Variable
    ...    new UiScrollable(new UiSelector().scrollable(true)).scrollIntoView(new UiSelector().text("${text}"))
    Click Element    android=${scrollable}
