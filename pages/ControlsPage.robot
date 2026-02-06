*** Settings ***
Documentation     Page Object for Controls (Light Theme) Page
Library           AppiumLibrary
Variables         ../locators/ControlsPageLocators.py


*** Keywords ***
Verify Controls Page Is Displayed
    [Documentation]    Verifies that Controls page is loaded
    Wait Until Page Contains Element    ${LIGHT_THEME_BUTTON}    timeout=10s

Click Light Theme
    [Documentation]    Clicks on Light Theme option
    Click Element    ${LIGHT_THEME_BUTTON}
    Sleep    1s

Verify Light Theme Screen Is Displayed
    [Documentation]    Verifies Light Theme screen loaded
    Wait Until Page Contains Element    ${TOGGLE_BUTTON}    timeout=10s

Toggle Button Should Be Present
    [Documentation]    Verifies toggle button exists
    Page Should Contain Element    ${TOGGLE_BUTTON}

Click Toggle Button
    [Documentation]    Clicks the toggle button
    Click Element    ${TOGGLE_BUTTON}
    Sleep    1s

Get Toggle Button State
    [Documentation]    Returns current toggle button state (true/false)
    ${state}=    Get Element Attribute    ${TOGGLE_BUTTON}    checked
    [Return]    ${state}

Verify Toggle State Changed
    [Arguments]    ${initial_state}    ${new_state}
    [Documentation]    Verifies that toggle state has changed
    Should Not Be Equal    ${initial_state}    ${new_state}
    ...    msg=Toggle button state did not change

Click Checkbox
    [Documentation]    Clicks the checkbox element
    Page Should Contain Element    ${CHECKBOX}
    Click Element    ${CHECKBOX}
    Sleep    1s

Get Radio Buttons
    [Documentation]    Returns list of radio button elements
    ${radio_buttons}=    Get WebElements    class_name=${RADIO_BUTTON_CLASS}
    [Return]    ${radio_buttons}

Click First Radio Button
    [Documentation]    Clicks the first radio button
    ${radio_buttons}=    Get Radio Buttons
    ${count}=    Get Length    ${radio_buttons}
    Run Keyword If    ${count} > 0
    ...    Click Element    ${radio_buttons}[0]
    Sleep    1s
