*** Settings ***
Documentation    Resources van TS1
Resource         ../Resources/master.resource
Library          DateTime

*** Keywords ***
Setup REST API
    Starten API Verbinding Via REST

Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht
    [Arguments]    ${json_body}    ${status}=200
    ${message}    Plaats Bericht Via Rest API Met Flexibel Bericht     ${json_body}    ${status}
    Log    ${message}
    RETURN    ${message}

Plaats Bericht Op Rest Api VAL VaaS XML
    [Arguments]    ${bestandsnaam}    ${status}=200
    ${message}    Plaats Bericht Via Rest API     ${bestandsnaam}    ${status}
    Log    ${message}
    RETURN    ${message}

Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht
    [Arguments]    ${response}    ${verwachte_waarden}    ${aantal}=20    ${wachttijd}=100ms
    Wait Until Keyword Succeeds    ${aantal}x    ${wachttijd}    Check Bericht Inhoud Op Basis Van Meerdere Attributen   ${response}    ${verwachte_waarden}