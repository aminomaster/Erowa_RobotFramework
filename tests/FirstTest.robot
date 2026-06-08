*** Settings ***
Library    RPA.Windows    AS    RPAW
Library    RPA.Desktop    AS    RPAD
Library    FlaUILibrary    AS    FLA

*** Variables ***
${APP_PATH}         c:/Winstat/Bin/WinstatPlusFrame.exe
${USERNAME}         supervisor
${PASSWORD}         supervisor
${NEW_ORDER}        TestBO
${NEW_POSITION}     TestPOS
${NEW_MWS}          TestMWS

*** Test Cases ***
Start application

    Launch application            ${APP_PATH}    
    Wait Until Element Exist      /Window[@Name='Logon']/ComboBox    10
    Set Text To Textbox           /Window[@Name='Logon']/ComboBox  ${USERNAME}
    Set Text To Textbox           /Window[@Name='Logon']/Edit   ${PASSWORD}
    FLA.Click                     /Window[@Name='Logon']/Button[@Name='OK']
    Wait Until Element Exist      /Window[@Name='JMS 4.0 Mold Line - supervisor']   5
    #FLA.Click                     /Pane[@Name='List Bar']/Pane[@AutomationID='60160'] 
    RPAD.Click                    point:73,110

Test of confirm dialog for Config Administration Config

    TRY
        Wait Until Element Exist    /Window[@Name='Confirmation']    10
        FLA.Click    /Window[@Name='Confirmation']/Button[@Name='No']
    EXCEPT
        Log    message='Dialog was not shown'
    END

Drag and drop

    #FLA.Move Mouse    /Window/Slider[@AutomationID='59920']
    #RPAD.Move Mouse    point=1910,155
    #FLA.Click    action=press
    #RPAD.Move Mouse    point=1910,654
    #FLA.Click    action=release
    
    
    RPAD.Move Mouse    point:1910,155
    #Sleep    time_=10
    RPAD.Press Mouse Button
    RPAD.Move Mouse    point:1910,754
    RPAD.Release Mouse Button

    #FLA.Drag And Drop   point=1910,155    point=1910,155

Create new order

    RPAD.Click    point:216,360    action=right_click
    RPAD.Click    point:257,499
    Wait Until Element Exist    /Window[1]/Window/Edit[2]    5
    #Sleep    time_=2
    Set Text To Textbox    /Window[1]/Window/Edit[2]    ${NEW_ORDER}
    #Set Text To Textbox           /Window[contains (@Name, 'Properties of']/ComboBox[@AutomationID='12001']    ${NEW_ORDER}
    #RPAD.Click    /Window[contains (@Name, 'Properties of']/Button[@Name='OK']
    FLA.Click    /Window[1]/Window/Button[1]
    
#Remove order    
    #RPAD.Click    point:
