*** Settings ***
Resource         ../Regressie-Testen/regressietest.resource

*** Keywords ***
Meerdere malen 1 bericht plaatsen
    [Arguments]    ${aantal}    ${json}
    FOR    ${i}    IN RANGE    ${aantal}
        Plaats Bericht Op Rest Api VAL VaaS XML    ${json}
    END

Setup REST API FT
    Starten API Verbinding Via REST