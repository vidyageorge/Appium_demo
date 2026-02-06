*** Settings ***
Documentation     Android Appium Demo with Robot Framework
Library           AppiumLibrary
Suite Setup       Open Application On Emulator
Suite Teardown    Close Application


*** Variables ***
${APPIUM_SERVER}          http://127.0.0.1:4723/wd/hub
${PLATFORM_NAME}          Android
${AUTOMATION_NAME}        UiAutomator2
${DEVICE_NAME}            Android Emulator
${APP_PACKAGE}            io.appium.android.apis
${APP_ACTIVITY}           .ApiDemos
${ANDROID_SDK}            C:\\Users\\vidya.g.DC\\AppData\\Local\\Android\\Sdk


*** Test Cases ***
Demo Test - Navigate And Interact
    [Documentation]    Demonstrates navigation and UI interaction
    [Tags]    demo    smoke
    
    Log To Console    \n🚀 Starting Demo Test...
    Wait Until Page Contains Element    accessibility_id=Views    timeout=10s
    
    Navigate To Controls Screen
    Interact With Toggle Button
    Interact With Checkbox
    Log To Console    ✅ Demo Test Completed Successfully!


*** Keywords ***
Open Application On Emulator
    [Documentation]    Opens the application on Android emulator
    Log To Console    \n📱 Connecting to Appium Server...
    
    Open Application
    ...    remote_url=${APPIUM_SERVER}
    ...    platformName=${PLATFORM_NAME}
    ...    automationName=${AUTOMATION_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    noReset=true
    ...    androidInstallPath=${ANDROID_SDK}
    
    Log To Console    ✅ Application launched successfully!
    Sleep    2s


Navigate To Controls Screen
    [Documentation]    Navigates to Views > Controls > Light Theme
    Log To Console    \n🔍 Navigating to Controls screen...
    
    # Click on Views
    Click Element    accessibility_id=Views
    Sleep    1s
    
    # Scroll to Controls and click
    ${element}=    Run Keyword And Return Status
    ...    Page Should Contain Element    accessibility_id=Controls
    
    Run Keyword If    ${element}==False
    ...    Scroll To Element    text=Controls
    
    Click Element    accessibility_id=Controls
    Sleep    1s
    
    # Click on Light Theme
    Click Element    accessibility_id=1. Light Theme
    Sleep    1s
    
    Log To Console    ✅ Navigation completed


Interact With Toggle Button
    [Documentation]    Clicks toggle button and validates state change
    Log To Console    \n🎯 Testing Toggle Button...
    
    ${toggle}=    Set Variable    io.appium.android.apis:id/toggle1
    
    # Get initial state
    ${initial_state}=    Get Element Attribute    ${toggle}    checked
    Log To Console    ➤ Initial state: ${initial_state}
    
    # Click toggle
    Click Element    ${toggle}
    Sleep    1s
    
    # Get new state
    ${new_state}=    Get Element Attribute    ${toggle}    checked
    Log To Console    ➤ New state: ${new_state}
    
    # Validate state changed
    Should Not Be Equal    ${initial_state}    ${new_state}
    Log To Console    ✅ Toggle button test passed!
    
    # Toggle back
    Click Element    ${toggle}
    Sleep    1s


Interact With Checkbox
    [Documentation]    Interacts with checkbox element
    Log To Console    \n☑ Testing Checkbox...
    
    ${checkbox}=    Set Variable    io.appium.android.apis:id/check1
    Click Element    ${checkbox}
    Sleep    1s
    
    Log To Console    ✅ Checkbox clicked successfully!


Scroll To Element
    [Arguments]    ${text}
    [Documentation]    Scrolls to find an element by text
    
    ${scrollable}=    Set Variable
    ...    new UiScrollable(new UiSelector().scrollable(true)).scrollIntoView(new UiSelector().text("${text}"))
    
    Click Element    android=${scrollable}
