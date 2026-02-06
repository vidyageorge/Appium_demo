*** Settings ***
Documentation     Step Definitions for Navigation Actions
Library           AppiumLibrary
Resource          ../pages/HomePage.robot
Resource          ../pages/ViewsPage.robot
Resource          ../pages/ControlsPage.robot


*** Keywords ***
I Am On The Home Page
    [Documentation]    Verifies user is on home page
    Verify Home Page Is Displayed

I Navigate To Views Screen
    [Documentation]    Navigates to Views screen
    Click Views
    Sleep    1s

I Navigate To Controls Section
    [Documentation]    Navigates to Controls section from Views
    Navigate To Controls

I Navigate To Light Theme Screen
    [Documentation]    Navigates to Light Theme screen
    Click Light Theme

I Should See The Views Page
    [Documentation]    Verifies Views page is displayed
    Verify Views Page Is Displayed

I Should See The Controls Page
    [Documentation]    Verifies Controls page is displayed
    Verify Controls Page Is Displayed

I Should See The Light Theme Screen
    [Documentation]    Verifies Light Theme screen is displayed
    Verify Light Theme Screen Is Displayed

I Navigate Through Views To Controls
    [Documentation]    Complete navigation flow
    I Navigate To Views Screen
    I Navigate To Controls Section
    I Navigate To Light Theme Screen
