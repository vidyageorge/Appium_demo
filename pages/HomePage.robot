*** Settings ***
Documentation     Page Object for API Demos Home Page
Library           AppiumLibrary
Resource          ../locators/HomePageLocators.robot


*** Keywords ***
Verify Home Page Is Displayed
    [Documentation]    Verifies that home page is loaded
    Wait Until Page Contains Element    ${HOME_VIEWS_BUTTON}    timeout=10s
    Page Should Contain Element    ${HOME_VIEWS_BUTTON}

Click Views
    [Documentation]    Clicks on Views button
    Click Element    ${HOME_VIEWS_BUTTON}
    Sleep    1s
