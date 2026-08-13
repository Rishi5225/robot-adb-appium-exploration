*** Settings ***
Library    AppiumLibrary
Library    OperatingSystem

Suite Setup       Open Android Settings App
Test Setup        Reset To Settings Home
Suite Teardown    Close Application


*** Variables ***
${REMOTE_URL}        http://127.0.0.1:4723
${PLATFORM_NAME}     Android
${AUTOMATION_NAME}   UiAutomator2
${DEVICE_NAME}       emulator-5554
${UDID}              emulator-5554
${APP_PACKAGE}       com.android.settings

${SEARCH_BAR}        id=com.android.settings:id/search_action_bar
${NETWORK_TEXT}      xpath=//android.widget.TextView[@text='Network & internet']


*** Keywords ***
Open Android Settings App
    Open Application    ${REMOTE_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    appium:automationName=${AUTOMATION_NAME}
    ...    appium:deviceName=${DEVICE_NAME}
    ...    appium:udid=${UDID}
    ...    appium:noReset=true
    Sleep    2s
    Activate Application    ${APP_PACKAGE}
    Sleep    3s


Reset To Settings Home
    # Press BACK twice to return from any Settings sub-page
    Press Keycode    4
    Sleep    1s
    Press Keycode    4
    Sleep    2s

    # If Settings was sent to background, activate it again
    Activate Application    ${APP_PACKAGE}
    Sleep    2s

    # Verify we are on the Settings home page
    Wait Until Element Is Visible    ${SEARCH_BAR}    10s


*** Test Cases ***
TC01 Verify Settings App Opens
    Page Should Contain Text    Settings
    Sleep    2s


TC02 Inspect Settings Page Source
    ${source}=    Get Source
    Create File    settings_source.xml    ${source}
    File Should Exist    settings_source.xml
    Sleep    2s


TC03 Verify Search Bar Using Resource ID
    Wait Until Element Is Visible    ${SEARCH_BAR}    10s
    Expect Element    ${SEARCH_BAR}    visible
    Sleep    2s


TC04 Verify Network And Internet Using XPath
    Wait Until Element Is Visible    ${NETWORK_TEXT}    10s
    Expect Element    ${NETWORK_TEXT}    visible
    Sleep    2s


TC05 Click Network And Internet Using XPath
    Click Element    ${NETWORK_TEXT}
    Sleep    3s

    ${source}=    Get Source
    Should Contain    ${source}    Internet

    Sleep    2s


TC06 Click Search Bar Using Resource ID
    Wait Until Element Is Visible    ${SEARCH_BAR}    10s
    Click Element    ${SEARCH_BAR}
    Sleep    3s We have kees