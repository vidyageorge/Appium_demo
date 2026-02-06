*** Settings ***
Documentation     Android Appium Demo with Robot Framework using Page Object Model
Library           AppiumLibrary
Resource          ../pages/BasePage.robot
Resource          ../pages/HomePage.robot
Resource          ../pages/ViewsPage.robot
Resource          ../pages/ControlsPage.robot

Suite Setup       Setup Test Suite
Suite Teardown    Teardown Test Suite


*** Test Cases ***
Demo Test - Navigate And Interact Using POM
    [Documentation]    Demonstrates navigation and UI interaction using Page Object Model
    [Tags]    demo    smoke    pom
    
    Log To Console    \n🚀 Starting POM Demo Test...
    
    # Home Page Actions
    Verify Home Page Is Displayed
    Click Views
    
    # Views Page Actions
    Verify Views Page Is Displayed
    Navigate To Controls
    
    # Controls Page Actions
    Verify Controls Page Is Displayed
    Click Light Theme
    Verify Light Theme Screen Is Displayed
    
    # Test Toggle Button
    Test Toggle Button Functionality
    
    # Test Other Elements
    Test Checkbox Functionality
    Test Radio Button Functionality
    
    Log To Console    ✅ POM Demo Test Completed Successfully!


*** Keywords ***
Setup Test Suite
    [Documentation]    Setup executed before test suite
    Log To Console    \n📱 Connecting to Appium Server...
    Open Application On Device
    Log To Console    ✅ Application launched successfully!
    Sleep    2s

Teardown Test Suite
    [Documentation]    Cleanup executed after test suite
    Log To Console    \n🔚 Closing application...
    Close Application On Device
    Log To Console    ✅ Application closed successfully!

Test Toggle Button Functionality
    [Documentation]    Tests toggle button interaction
    Log To Console    \n🎯 Testing Toggle Button...
    
    Toggle Button Should Be Present
    
    ${initial_state}=    Get Toggle Button State
    Log To Console    ➤ Initial toggle state: ${initial_state}
    
    Click Toggle Button
    ${new_state}=    Get Toggle Button State
    Log To Console    ➤ New toggle state: ${new_state}
    
    Verify Toggle State Changed    ${initial_state}    ${new_state}
    Log To Console    ✅ Toggle button test passed!
    
    # Toggle back to original state
    Click Toggle Button
    ${final_state}=    Get Toggle Button State
    Log To Console    ➤ Final toggle state: ${final_state}
    Should Be Equal    ${initial_state}    ${final_state}
    Log To Console    ✅ Toggle returned to original state!

Test Checkbox Functionality
    [Documentation]    Tests checkbox interaction
    Log To Console    \n☑ Testing Checkbox...
    Click Checkbox
    Log To Console    ✅ Checkbox clicked successfully!

Test Radio Button Functionality
    [Documentation]    Tests radio button interaction
    Log To Console    \n🔘 Testing Radio Buttons...
    ${radio_buttons}=    Get Radio Buttons
    ${count}=    Get Length    ${radio_buttons}
    Log To Console    ➤ Found ${count} radio buttons
    
    Run Keyword If    ${count} > 0
    ...    Click First Radio Button
    Log To Console    ✅ Radio button selected successfully!
