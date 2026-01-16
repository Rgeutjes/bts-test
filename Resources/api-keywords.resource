*** Settings ***
Documentation    Alle VaaS keywords tbv API's
Resource          master.resource

*** Keywords ***
Starten API Verbinding Via REST
    Create Session    ${REST_API.login_alias}    ${REST_API.base_url}    disable_warnings=1

Maak Bericht Met Keyword
    [Arguments]
    ...    ${bestand}=__NOT_PROVIDED__
    ...    ${encoding}=8
    ...    ${startDate}=2024-01-01
    ...    ${endDate}=2024-12-31
    ...    ${belastingJaar}=2024
    ...    ${relatienrSWO}=SWO99999
    ...    &{payload_replacements}

    ${xml_payload}=    Set Variable    ${EMPTY}
    
    # Lees het bestand als het is meegegeven
    IF    '${bestand}' != '__NOT_PROVIDED__' and '${bestand}' != '${EMPTY}'
        ${xml_payload}=    Get File    ${FOLDER.input}${bestand}
        
        # Voeg encoding default toe aan replacements
        Set To Dictionary    ${payload_replacements}    encoding=${encoding}
        
        # Voeg startDate default toe aan replacements
        Set To Dictionary    ${payload_replacements}    startDate=${startDate}

        # Voeg endDate default toe aan replacements
        Set To Dictionary    ${payload_replacements}    endDate=${endDate}       

        # Voeg belastingJaar default toe aan replacements
        Set To Dictionary    ${payload_replacements}    belastingJaar=${belastingJaar}  

        # Voeg relatienrSWO default toe aan replacements
        Set To Dictionary    ${payload_replacements}    relatienrSWO=${relatienrSWO}  

        # Vervang placeholders in de XML
        FOR    ${key}    ${value}    IN    &{payload_replacements}
            ${xml_payload}=    Replace String    ${xml_payload}    {{${key}}}    ${value}
        END
    END

    RETURN    ${xml_payload}

Plaats Bericht Via Rest API
    [Arguments]    ${bestandsnaam}    ${status}
    ${body}    Get File    ${FOLDER.input}${bestandsnaam}
    &{headers}    Create Dictionary    
    ...    Content-Type=application/xml
    
    Log    Headers: ${headers}  
    Log    ${REST_API.login_alias}
    
    ${response}    POST On Session    ${REST_API.login_alias}    
    ...    ${ENDPOINT.bts}      
    ...    data=${body}    
    ...    headers=${headers}    
    ...    expected_status=${status}    
    ...    expected_status=any
    
    ${postURL}=    Set Variable    ${REST_API.base_url}${ENDPOINT.bts} 
    Log    ${postURL}
    
    Log    Response Status: ${response.status_code}
    Log    Response Headers: ${response.headers}
    Log    Response Text: ${response.text}

    RETURN    ${response.text}

Plaats Bericht Via Rest API Met Flexibel Bericht
    [Arguments]    ${json_body}    ${status}
    &{headers}    Create Dictionary    
    ...    Content-Type=application/xml
    
    Log    Headers: ${headers}  
    Log    ${REST_API.login_alias}
    
    ${response}    POST On Session    ${REST_API.login_alias}    
    ...    ${ENDPOINT.bts}      
    ...    data=${json_body}    
    ...    headers=${headers}    
    ...    expected_status=${status}    
    ...    expected_status=any
    
    ${postURL}=    Set Variable    ${REST_API.base_url}${ENDPOINT.bts} 
    Log    ${postURL}
    
    Log    Response Status: ${response.status_code}
    Log    Response Headers: ${response.headers}
    Log    Response Text: ${response.text}

    RETURN    ${response.text}

Check Bericht Inhoud Op Basis Van Meerdere Attributen
    [Arguments]    ${response}    ${verwachte_waarden}
    ${json}=    Convert String To Json    ${response}
    FOR    ${attribuut}    IN    @{verwachte_waarden.keys()}
        ${verwacht}=    Get From Dictionary    ${verwachte_waarden}    ${attribuut}
        ${gevonden}=    Get Value From Json    ${json}    $.${attribuut}
        ${gevonden_str}=    Convert To String    ${gevonden}
        Should Contain    ${gevonden_str}    ${verwacht}
    END