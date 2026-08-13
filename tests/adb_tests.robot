*** Settings ***
Library    Process
Library    OperatingSystem
Library    BuiltIn

*** Variables ***
${ADB}    adb

*** Test Cases ***

TC01 Verify Android Emulator Connection
    ${result}=    Run Process    ${ADB}    devices    stdout=PIPE
    Log To Console    ${result.stdout}
    Should Contain    ${result.stdout}    emulator

TC02 Get Android Device Model
    ${result}=    Run Process    ${ADB}    shell    getprop    ro.product.model    stdout=PIPE
    Log To Console    Device Model: ${result.stdout}
    Should Not Be Empty    ${result.stdout}

TC03 Launch Android Settings Using ADB
    ${result}=    Run Process    ${ADB}    shell    am    start    -a    android.settings.SETTINGS    stdout=PIPE
    Log To Console    ${result.stdout}
    Should Contain    ${result.stdout}    Starting: Intent

TC04 Capture Android Screenshot
    Run Process    ${ADB}    exec-out    screencap    -p    stdout=emulator_screenshot.png
    File Should Exist    emulator_screenshot.png
    ${size}=    Get File Size    emulator_screenshot.png
    Log To Console    Screenshot Size: ${size} bytes
    Should Be True    ${size} > 0

TC05 Perform Swipe Action Using ADB
    ${result}=    Run Process    ${ADB}    shell    input    swipe    500    1800    500    500    500    stdout=PIPE
    Should Be Equal As Integers    ${result.rc}    0
    Log To Console    Swipe action completed successfully

TC06 Launch Settings And Navigate Using Swipe
    Run Process    ${ADB}    shell    am    start    -a    android.settings.SETTINGS    stdout=PIPE
    Sleep    2s
    ${result}=    Run Process    ${ADB}    shell    input    swipe    500    1800    500    500    500    stdout=PIPE
    Should Be Equal As Integers    ${result.rc}    0
    Log To Console    Settings opened and swipe action executed