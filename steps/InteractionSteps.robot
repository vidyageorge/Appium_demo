*** Settings ***
Documentation     Step Definitions for UI Element Interactions
Library           AppiumLibrary
Resource          ../pages/ControlsPage.robot


*** Keywords ***
I Click The Toggle Button
    [Documentation]    Clicks toggle button
    Log To Console    \n🎯 Testing Toggle Button...
    Click Toggle Button

The Toggle Button State Should Change
    [Documentation]    Verifies toggle state changed
    [Arguments]    ${initial_state}
    ${new_state}=    Get Toggle Button State
    Log To Console    ➤ Initial state: ${initial_state}
    Log To Console    ➤ New state: ${new_state}
    Verify Toggle State Changed    ${initial_state}    ${new_state}
    Log To Console    ✅ Toggle button state changed!
    [Return]    ${new_state}

I Toggle The Button Back
    [Documentation]    Toggles button back to original state
    Click Toggle Button

The Toggle Should Return To Original State
    [Arguments]    ${initial_state}    ${current_state}
    Should Be Equal    ${initial_state}    ${current_state}
    Log To Console    ✅ Toggle returned to original state!

I Click The Checkbox
    [Documentation]    Clicks checkbox element
    Log To Console    \n☑ Testing Checkbox...
    Click Checkbox
    Log To Console    ✅ Checkbox clicked!

I Click The First Radio Button
    [Documentation]    Clicks first radio button
    Log To Console    \n🔘 Testing Radio Button...
    ${radio_buttons}=    Get Radio Buttons
    ${count}=    Get Length    ${radio_buttons}
    Log To Console    ➤ Found ${count} radio buttons
    Run Keyword If    ${count} > 0
    ...    Click First Radio Button
    Log To Console    ✅ Radio button clicked!

I Should Be Able To Interact With Toggle Button
    [Documentation]    Complete toggle button test flow
    Toggle Button Should Be Present
    ${initial_state}=    Get Toggle Button State
    I Click The Toggle Button
    ${new_state}=    The Toggle Button State Should Change    ${initial_state}
    I Toggle The Button Back
    ${final_state}=    Get Toggle Button State
    The Toggle Should Return To Original State    ${initial_state}    ${final_state}
