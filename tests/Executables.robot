*** Settings ***
Library    OperatingSystem
Library    RPA.Windows
Library    Process        # <--- Použijeme standardní knihovnu Process
Library    Collections

*** Variables ***
@{SEARCH_PATHS}    C:\\Winstat\\Bin    C:\\JMSPro\\Bin
@{EXE_FILES}       CSAlarmServer.exe    BatchExe.exe    bhs_ident.exe    ChangeFeedback.exe    CheckDotNetVersion.exe    clNavisionFeedback.exe    CMM_TI.exe


*** Test Cases ***
Otestuj Spusteni Vsech Aplikaci
    FOR    ${exe_name}    IN    @{EXE_FILES}
        ${found_path}=    Find Executable Path    ${exe_name}
        
        IF    "${found_path}" != "NONE"
            Run Keyword And Continue On Failure    Test Single Application    ${found_path}    ${exe_name}
        ELSE
            Run Keyword And Continue On Failure    Fail    Aplikace ${exe_name} nebyla nalezena.
        END
    END

*** Keywords ***
Find Executable Path
    [Arguments]    ${filename}
    FOR    ${base_path}    IN    @{SEARCH_PATHS}
        ${full_path}=    Set Variable    ${base_path}\\${filename}
        ${exists}=       Run Keyword And Return Status    File Should Exist    ${full_path}
        IF    ${exists}    RETURN    ${full_path}
    END
    RETURN    NONE

Test Single Application
    [Arguments]    ${path}    ${name}
    Log    Pokus o spuštění: ${name}
    
    # 1. Spuštění přes RPA.Windows (vrací handle nebo objekt okna, ne proces)
    Windows Run    ${path}   wait_time=5
    
   # Dynamické čekání na proces (max 20 sekund)
    ${process_started}=    Set Variable    ${FALSE}
    FOR    ${i}    IN RANGE    20
        ${result}=    Run Process    tasklist /FI "IMAGENAME eq ${name}"    shell=True
        IF    "${name}" in """${result.stdout}"""
            ${process_started}=    Set Variable    ${TRUE}
            BREAK
        END
        Sleep    1s
    END

    IF    ${process_started}
        Log    Aplikace ${name} nalezena po ${i} sekundách.
        Run Process    taskkill /F /IM ${name} /T    shell=True
    ELSE
        Fail    Aplikace ${name} se nespustila (nenalezena v tasklistu).
    END