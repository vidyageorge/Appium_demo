*** Settings ***
Documentation     BDD-Style Test Using Gherkin Keywords (Given/When/Then)
...               This demonstrates Behavior-Driven Development approach with Robot Framework

Library           AppiumLibrary
Resource          ../steps/CommonSteps.robot
Resource          ../steps/NavigationSteps.robot
Resource          ../steps/InteractionSteps.robot

Suite Setup       Given The Application Is Launched
Suite Teardown    Then The Application Should Be Closed


*** Test Cases ***
Scenario: User Can Navigate Through App Screens
    [Documentation]    As a user, I want to navigate through different app screens
    [Tags]    bdd    smoke    navigation
    
    Given I Am On The Home Page
    When I Navigate To Views Screen
    Then I Should See The Views Page
    
    When I Navigate To Controls Section
    Then I Should See The Controls Page
    
    When I Navigate To Light Theme Screen
    Then I Should See The Light Theme Screen
    
    Log To Console    \n✅ Navigation Scenario Passed!


Scenario: User Can Interact With Toggle Button
    [Documentation]    As a user, I want to toggle a button and see the state change
    [Tags]    bdd    smoke    interaction
    
    Given I Am On The Home Page
    When I Navigate Through Views To Controls
    Then I Should See The Light Theme Screen
    
    And I Should Be Able To Interact With Toggle Button
    
    Log To Console    \n✅ Toggle Button Scenario Passed!


Scenario: User Can Interact With Multiple UI Elements
    [Documentation]    As a user, I want to interact with various UI elements
    [Tags]    bdd    regression    interaction
    
    Given I Am On The Home Page
    When I Navigate Through Views To Controls
    Then I Should See The Light Theme Screen
    
    When I Click The Checkbox
    And I Click The First Radio Button
    
    Log To Console    \n✅ Multiple Elements Scenario Passed!


Scenario Outline: User Can Toggle Button Multiple Times
    [Documentation]    As a user, I want to toggle button multiple times
    [Tags]    bdd    regression    data-driven
    [Template]    Toggle Button Multiple Times
    
    # Times to toggle
    2
    3
    4


*** Keywords ***
Toggle Button Multiple Times
    [Arguments]    ${times}
    [Documentation]    Toggles button specified number of times
    
    Log To Console    \n🔄 Toggling button ${times} times...
    
    I Am On The Home Page
    I Navigate Through Views To Controls
    
    FOR    ${index}    IN RANGE    ${times}
        I Click The Toggle Button
        Sleep    0.5s
    END
    
    Log To Console    ✅ Toggled ${times} times successfully!
