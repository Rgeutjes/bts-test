*** Settings ***
Documentation    Alle VaaS keywords tbv API's
Resource          master.resource

*** Keywords ***
Starten API Verbinding Via REST
    Create Session    ${REST_API.login_alias}    ${REST_API.base_url}    disable_warnings=1

Maak JSON Met Keyword
    [Arguments]
    ...    ${gebeurtenisId}=__NOT_PROVIDED__    ${berichtId}=__NOT_PROVIDED__
    ...    ${bestandsReferentie}=__NOT_PROVIDED__
    ...    ${berichtFormaat}=__NOT_PROVIDED__
    ...    ${payload_bestand}=__NOT_PROVIDED__    ${payload_inhoud}=__NOT_PROVIDED__
    ...    ${validatieHard}=${NONE}    ${maxHard}=10
    ...    ${validatieZacht}=${NONE}    ${maxZacht}=5
    ...    ${encoding}=8
    ...    &{payload_replacements}

    # Bouw de basis JSON dictionary
    ${json_dict}=    Create Dictionary

    # Voeg gebeurtenisId toe als deze is meegegeven
    IF    '${gebeurtenisId}' != '__NOT_PROVIDED__'
        Set To Dictionary    ${json_dict}    gebeurtenisId=${gebeurtenisId}
    END

    # Voeg berichtId toe als deze is meegegeven
    IF    '${berichtId}' != '__NOT_PROVIDED__'
        Set To Dictionary    ${json_dict}    berichtId=${berichtId}
    END

    # Voeg berichtformaat toe als deze is meegegeven (voor alle scenario's)
    IF    '${berichtFormaat}' != '__NOT_PROVIDED__'
        Set To Dictionary    ${json_dict}    berichtformaat=${berichtFormaat}
    END

    # Bepaal welk scenario: bestandsReferentie, payload uit bestand, payload direct, of geen payload
    IF    '${bestandsReferentie}' != '__NOT_PROVIDED__'
        # Scenario 1: Bestandsreferentie (ook als deze leeg is)
        Set To Dictionary    ${json_dict}    bestandsreferentie=${bestandsReferentie}

    ELSE IF    '${payload_bestand}' != '__NOT_PROVIDED__'
        # Scenario 2: Payload uit bestand (kan leeg zijn voor testen)
        
        ${xml_payload}=    Set Variable    ${EMPTY}
        
        # Lees alleen het bestand als de naam niet leeg is
        IF    '${payload_bestand}' != '${EMPTY}'
            ${xml_payload}=    Get File    ${FOLDER.input}${payload_bestand}
            
            # Voeg encoding default toe aan replacements
            Set To Dictionary    ${payload_replacements}    encoding=${encoding}
            
            # Vervang placeholders in de XML
            FOR    ${key}    ${value}    IN    &{payload_replacements}
                ${xml_payload}=    Replace String    ${xml_payload}    {{${key}}}    ${value}
            END
        END

        # Voeg stuurgegevens toe (indien aanwezig)
        @{stuurgegevens}=    Create List

        IF    '${validatieHard}' != 'None'
            ${hard}=    Create Dictionary    type=${validatieHard}    maxMeldingen=${maxHard}
            Append To List    ${stuurgegevens}    ${hard}
        END

        IF    '${validatieZacht}' != 'None'
            ${zacht}=    Create Dictionary    type=${validatieZacht}    maxMeldingen=${maxZacht}
            Append To List    ${stuurgegevens}    ${zacht}
        END

        ${stuurgegevens_length}=    Get Length    ${stuurgegevens}
        IF    ${stuurgegevens_length} > 0
            Set To Dictionary    ${json_dict}    stuurgegevens=${stuurgegevens}
        END

        # Voeg de payload toe (ook als deze leeg is)
        Set To Dictionary    ${json_dict}    payload=${xml_payload}

    ELSE IF    '${payload_inhoud}' != '__NOT_PROVIDED__'
        # Scenario 3: Payload direct meegeven als string
        
        # Voeg stuurgegevens toe (indien aanwezig)
        @{stuurgegevens}=    Create List

        IF    '${validatieHard}' != 'None'
            ${hard}=    Create Dictionary    type=${validatieHard}    maxMeldingen=${maxHard}
            Append To List    ${stuurgegevens}    ${hard}
        END

        IF    '${validatieZacht}' != 'None'
            ${zacht}=    Create Dictionary    type=${validatieZacht}    maxMeldingen=${maxZacht}
            Append To List    ${stuurgegevens}    ${zacht}
        END

        ${stuurgegevens_length}=    Get Length    ${stuurgegevens}
        IF    ${stuurgegevens_length} > 0
            Set To Dictionary    ${json_dict}    stuurgegevens=${stuurgegevens}
        END

        # Voeg de payload toe (ook als deze leeg is)
        Set To Dictionary    ${json_dict}    payload=${payload_inhoud}
    END

    # Converteer naar JSON string
    ${json_string}=    Evaluate    json.dumps($json_dict, ensure_ascii=False, indent=2)    json

    RETURN    ${json_string}

Plaats Bericht Via Rest API
    [Arguments]    ${bestandsnaam}    ${status}
    ${body}    Get File    ${FOLDER.input}${bestandsnaam}
    &{headers}    Create Dictionary    
    ...    Content-Type=application/json
    
    Log    Headers: ${headers}  
    Log    ${REST_API.login_alias}
    
    ${response}    POST On Session    ${REST_API.login_alias}    
    ...    ${ENDPOINT.validatexml}      
    ...    data=${body}    
    ...    headers=${headers}    
    ...    expected_status=${status}    
    ...    expected_status=any
    
    ${postURL}=    Set Variable    ${REST_API.base_url}${ENDPOINT.validatexml} 
    Log    ${postURL}
    
    Log    Response Status: ${response.status_code}
    Log    Response Headers: ${response.headers}
    Log    Response Text: ${response.text}

    RETURN    ${response.text}

Plaats Bericht Via Rest API Met Flexibel Bericht
    [Arguments]    ${json_body}    ${status}
    &{headers}    Create Dictionary    
    ...    Content-Type=application/json
    
    Log    Headers: ${headers}  
    Log    ${REST_API.login_alias}
    
    ${response}    POST On Session    ${REST_API.login_alias}    
    ...    ${ENDPOINT.validatexml}      
    ...    data=${json_body}    
    ...    headers=${headers}    
    ...    expected_status=${status}    
    ...    expected_status=any
    
    ${postURL}=    Set Variable    ${REST_API.base_url}${ENDPOINT.validatexml} 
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