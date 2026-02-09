*** Settings ***
Documentation     Login with LINE (Manual) and View Health History
Library           SeleniumLibrary
Suite Setup       Open And Login


*** Keywords ***
Open And Login
    Open Browser    https://chiangmuan.igovapp.com/service/explore    chrome
    Maximize Browser Window
    Set Selenium Speed    1s
    Log To Console    >>> Please click "Login with LINE" and complete login <<<
    Wait Until Page Contains Element    //span[text()='ฐานข้อมูลสุขภาพ']    30s

Go To Health History
    Wait Until Element Is Visible    //a[contains(@href,'/health')]    20s
    Click Element    //a[contains(@href,'/health')]
    Wait Until Element Is Visible    //a[contains(@href,'/health/list')]    20s
    
    Wait Until Page Contains    ประวัติการตรวจสุขภาพ    10s

*** Test Cases ***
Login With LINE Successfully
    [Documentation]    Verify user can login with LINE
    Page Should Contain    ฐานข้อมูลสุขภาพ

View Health History After Login
    [Documentation]    Verify user can view health history
    Go To Health History
