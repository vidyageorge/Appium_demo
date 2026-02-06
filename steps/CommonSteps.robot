*** Settings ***
Documentation     Common Step Definitions for Application Setup and Teardown
Library           AppiumLibrary
Resource          ../pages/BasePage.robot


*** Keywords ***
The Application Is Launched
    [Documentation]    Launches the application on device
    Log To Console    \n📱 Connecting to Appium Server...
    Open Application On Device
    Log To Console    ✅ Application launched successfully!
    Sleep    2s

The Application Should Be Closed
    [Documentation]    Closes the application
    Log To Console    \n🔚 Closing application...
    Close Application On Device
    Log To Console    ✅ Application closed successfully!

The Application Is Running
    [Documentation]    Verifies application is running
    Wait Until Page Contains Element    accessibility_id=Views    timeout=10s
