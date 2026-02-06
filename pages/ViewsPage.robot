*** Settings ***
Documentation     Page Object for Views Page
Library           AppiumLibrary
Resource          BasePage.robot
Resource          ../locators/ViewsPageLocators.robot


*** Keywords ***
Verify Views Page Is Displayed
    [Documentation]    Verifies that Views page is loaded
    Wait Until Page Contains Element    ${VIEWS_CONTROLS_BUTTON}    timeout=10s

Navigate To Controls
    [Documentation]    Scrolls to and clicks Controls
    Run Keyword And Return Status    Page Should Contain Element    ${VIEWS_CONTROLS_BUTTON}
    Run Keyword If    '${TEST STATUS}' == 'FAIL'
    ...    Scroll To Text Element    Controls
    Click Element    ${VIEWS_CONTROLS_BUTTON}
    Sleep    1s
