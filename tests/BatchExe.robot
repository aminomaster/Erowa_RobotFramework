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

${BATCH}    BatchExe.exe
${BATCH_IMAGE}    ${IMAGE_PATH}/Batch.png 
#${BATCH_ARG}




*** Test Cases ***

#Start 3Rident
    #Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${3RID}    ${3RID_IMAGE}    ${3RID_ARG}

Start BatchExe
    [Teardown]    Close Application    ${BATCH}
    Run Keyword And Continue On Failure    Test Single Application    ${PATH}    ${BATCH}    ${BATCH_IMAGE}    ${EMPTY}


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



