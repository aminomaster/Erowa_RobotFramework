*** Settings ***
Library    OperatingSystem
Library    RPA.Windows
Library    RPA.Desktop
Library    Process        # <--- Použijeme standardní knihovnu Process
Library    Collections



*** Variables ***

${PATH}    c:/Winstat/Bin
${IMAGE_PATH}    c:/Erowa_RobotFramework/images
#${HEART}    WinstatPlusHeart.exe

${CSALARM}    CSAlarmServer.exe
${CSALARM_IMAGE}    ${IMAGE_PATH}/CSAlaramServer.png

${CHANGEFEED}    ChangeFeedback.exe
${CHANGEFEED_IMAGE}    ${IMAGE_PATH}/ChangeFeedback.png 

#${3RID}    3Rident.exe
#${3RID_IMAGE}    ${IMAGE_PATH}/images/3RID.png 
#${3RID_ARG}    c:/Winstat/Custom/Config/3Rident.xml 

${BATCH}    BatchExe.exe
${BATCH_IMAGE}    ${IMAGE_PATH}/Batch.png 
#${BATCH_ARG}

${BHS}    bhs_ident.exe
${BHS_IMAGE}    ${IMAGE_PATH}/BHSIdent.png
${BHS_ARG}    /Sbhsident.ini 


#${CHECKDOT}    CheckDotNetVersion.exe
#${CHECKDOT_IMAGE}    ${IMAGE_PATH}/CHECKDOT.png

${CLNAV}    clNavisionFeedback.exe
${CLNAV_IMAGE}    ${IMAGE_PATH}/CLNAV.png
${CLNAV_ARG}    /SNAVISION_FEEDBACK_CONFIG.INI

${CMMTI}    CMM_TI.exe
${CMMTI_IMAGE}    ${IMAGE_PATH}/CMM_TI.png

${CONFIGURATOR}    c:/Winstat/Bin/Configurator.exe
${CONFIGURATOR_IMAGE}    ${IMAGE_PATH}/Configimage.png
${CONFIGURATOR_TASK_NAME}       Configurator.exe

${CON3R}    Connect3R.exe
${CON3R_IMAGE}    ${IMAGE_PATH}/CON3R.png
#${CON3R_TASK_NAME}    Connect3R MFC Application (32 bit)

${CSDPSOFLEX}    CS_DP_Soflex.exe
${CSDPSOFLEX_IMAGE}    ${IMAGE_PATH}/CSDPSOFLEX.png
${CSDPSOFLEX_ARG}    /SCS_DP_Soflex.ini

${CSEVENT}    CSEventSystem.exe
${CSEVENT_IMAGE}    ${IMAGE_PATH}/CSEVENT.png

#${CSCODE}    .exe
#${CSCODE_IMAGE}    ${IMAGE_PATH}/.png

${CSEXECHOST}    CsExecutionHost.exe
${CSEXECHOST_IMAGE}    ${IMAGE_PATH}/CSEXECHOST.png

#${CSKARDEX}    .exe
#${CSKARDEX_IMAGE}    ${IMAGE_PATH}/.png
#${CSKARDEX_ARG}    /SCsKardexConnection.xml

${CSMTCONNECT}    CSMTConnect.exe
${CSMTCONNECT_IMAGE}    ${IMAGE_PATH}/CSMTCONNECT.png
#${_ARG}    /S

${CSNAMEENGTEST}    CsNamingEngineTester.exe
${CSNAMEENGTEST_IMAGE}    ${IMAGE_PATH}/CSNAMEENGTEST.png
#${CSNAMEENGTEST_ARG}    /S

${CSWEBHOST}    CSNetWebHost.exe
${CSWEBHOST_IMAGE}    ${IMAGE_PATH}/CSWEBSRV.png
#${_ARG}    /S

${CSWEBUI}    CSNetWebUI.exe
${CSWEBUI_IMAGE}    ${IMAGE_PATH}/CSWEBUI.png
#${CSWEBUI_TASK_NAME}    CSNetWebUI.exe
#${_ARG}    /S

${CSWEBWS}    CSNetWebWS.exe
${CSWEBWS_IMAGE}    ${IMAGE_PATH}/CSWEBWS.png
#${CSWEBWS_TASK_NAME}    CSNetWebWS (32 bit)
#${_ARG}    /S

#${}    .exe
#${_IMAGE}    ${IMAGE_PATH}/.png
#${_ARG}    /S

#${}    .exe
#${_IMAGE}    ${IMAGE_PATH}/.png
#${_ARG}    /S

#${}    .exe
#${_IMAGE}    ${IMAGE_PATH}/.png
#${_ARG}    /S



*** Test Cases ***

#Start 3Rident
    #Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${3RID}    ${3RID_IMAGE}    ${3RID_ARG}

Start CSAlarmServer
    [Teardown]    Close Application    ${CSALARM}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CSALARM}    ${CSALARM_IMAGE}    ${EMPTY}

Start BatchExe
    [Teardown]    Close Application    ${BATCH}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${BATCH}    ${BATCH_IMAGE}    ${EMPTY}

Start BHS_ident
    [Teardown]    Close Application    ${BHS}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${BHS}    ${BHS_IMAGE}    ${BHS_ARG}

Start ChangeFeedback
    [Teardown]    Close Application    ${CHANGEFEED}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CHANGEFEED}    ${CHANGEFEED_IMAGE}    ${EMPTY}

#Start CheckDotNetVersion
    #[Teardown]    Close Application    ${CHECKDOT}
    #Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CHECKDOT}

Start ClNavisionFeedback
    [Teardown]    Close Application    ${CLNAV}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CLNAV}    ${CLNAV_IMAGE}    ${CLNAV_ARG}

Start CMM_TI
    [Teardown]    Close Application    ${CMMTI}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CMMTI}    ${CMMTI_IMAGE}    ${EMPTY}

Start Configurator
    [Teardown]    Close Application    ${CONFIGURATOR}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CONFIGURATOR}    ${CONFIGURATOR_IMAGE}    ${EMPTY}    ${CONFIGURATOR_TASK_NAME} 

Start Connect3R
    [Teardown]    Close Application    ${CON3R}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CON3R}    ${CON3R_IMAGE}    ${EMPTY}    #${CON3R_TASK_NAME}

Start CS_DP_Soflex
    [Teardown]    Close Application    ${CSDPSOFLEX}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CSDPSOFLEX}    ${CSDPSOFLEX_IMAGE}    ${CSDPSOFLEX_ARG}

#Start CsCodeReaderSrv.exe
    #[Teardown]    Close Application    ${CSCODE}
    #un Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CSCODE}    ${CSCODE_IMAGE}    ${EMPTY}    

Start CsEventSystem
    [Teardown]    Close Application    ${CSEVENT}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CSEVENT}    ${CSEVENT_IMAGE}    ${EMPTY}    

Start CsExecutionHost
    [Teardown]    Close Application    ${CSEXECHOST}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CSEXECHOST}    ${CSEXECHOST_IMAGE}    ${EMPTY}    

#Start CsKardexConnection
    #[Teardown]    Close Application    ${CSKARDEX}
    #Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CSKARDEX}    ${CSKARDEX_IMAGE}    ${EMPTY}
    # NOE: Object refernce is not set to an instance of object    

Start CSMTConnect
    [Teardown]    Close Application    ${CSMTCONNECT}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CSMTCONNECT}    ${CSMTCONNECT_IMAGE}    ${EMPTY}    

Start CsNamingEngineTester
    [Teardown]    Close Application    ${CSNAMEENGTEST}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CSNAMEENGTEST}    ${CSNAMEENGTEST_IMAGE}    ${EMPTY}    

Start CSNetWebHost
    [Teardown]    Close Application    ${CSWEBHOST}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CSWEBHOST}    ${CSWEBHOST_IMAGE}    ${EMPTY}    

Start CSNetWebUI
    [Setup]    Pre-Test Clean
    [Teardown]    Close Application    ${CSWEBUI}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CSWEBUI}    ${CSWEBUI_IMAGE}    ${EMPTY}    #${CSWEBUI_TASK_NAME}

Start CSNetWebWS
    [Teardown]    Close Application    ${CSWEBWS}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${CSWEBWS}    ${CSWEBWS_IMAGE}    ${EMPTY}    #${CSWEBWS_TASK_NAME}

#Start
    #[Teardown]    Close Application    ${}
    #Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${}    ${_IMAGE}    ${EMPTY} 

#Start
    #[Teardown]    Close Application    ${}
    #Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${}    ${_IMAGE}    ${EMPTY} 

#Start
    #[Teardown]    Close Application    ${}
    #Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${}    ${_IMAGE}    ${EMPTY} 

#Start
    #[Teardown]    Close Application    ${}
    #Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${}    ${_IMAGE}    ${EMPTY} 

#Start
    #[Teardown]    Close Application    ${}
    #Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${}    ${_IMAGE}    ${EMPTY} 

#Start
    #[Teardown]    Close Application    ${}
    #Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${}    ${_IMAGE}    ${EMPTY} 

#Start
    #[Teardown]    Close Application    ${}
    #Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${}    ${_IMAGE}    ${EMPTY} 



*** Keywords ***

Test Single Application
    [Arguments]    ${path}    ${name}    ${image_file}=${EMPTY}    ${args}=${EMPTY}    ${tasklist_name}=${EMPTY}
    Log    Starting of: ${name}
    
    # 1. Určení jména procesu pro hledání
    ${process_search_name}=    Set Variable If    "${tasklist_name}"!="${EMPTY}"    ${tasklist_name}    ${name}

    # 2. Spuštění aplikace
    IF    "${args}"!="${EMPTY}" 
        Start Process    ${path}\\${name} ${args}    shell=True
    ELSE
        Windows Run    ${name}    wait_time=1
    END
    
    # 3. Čekání na aplikaci v tasklistu (Čistá verze bez Pythonu)
    ${process_started}=    Set Variable    ${FALSE}

    FOR    ${i}    IN RANGE    20
        # Použijeme bezpečný filtr /FI pro konkrétní aplikaci
        ${result}=    Run Process    tasklist /FI "IMAGENAME eq ${process_search_name}"    shell=True
        
        # Ověření, zda je název procesu v textu výstupu
        IF    "${process_search_name}" in """${result.stdout}"""
            ${process_started}=    Set Variable    ${TRUE}
            BREAK
        END
        Sleep    1s
    END
    
    # 4. Image recognition
    IF    ${process_started}
        Log    Aplikace ${name} nalezena v procesech jako ${process_search_name}.
        IF    "${image_file}" != "${EMPTY}"
            Log    Checking visually that application is started
            Wait For Element    image:${image_file}    timeout=25
        ELSE 
           Log    Visual check of ${name} was not successful.   
        END
    ELSE
        Fail    Application ${name}, searched as ${process_search_name}, was not found in tasklist.
    END
    
Pre-Test Clean
    Run Process    taskkill /F /IM WinstatPlusHeart.exe /T    shell=True
    Run Process    taskkill /F /IM zslogsrv.exe /T    shell=True  
    Run Process    taskkill /F /IM CSNetWebHost.exe /T    shell=True
    Sleep    2s


Close application
    [Arguments]    ${name}    ${tasklist_name}=${EMPTY}

    # Určení jména pro vypnutí
    ${process_to_kill}=    Set Variable If    "${tasklist_name}" != "${EMPTY}"    ${tasklist_name}    ${name}

    Log    Ukončuji aplikaci/proces: ${process_to_kill}
      
    Run Process    taskkill /F /IM ${process_to_kill} /T    shell=True
    Run Process    taskkill /F /IM ${process_to_kill}* /T    shell=True
    Sleep    2s



