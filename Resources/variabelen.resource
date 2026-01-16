*** Settings ***
Documentation     Alle algemene variabelen binnen de VaaS testset
Resource          master.resource

*** Variables ***
&{FOLDER}
...    input=${EXECDIR}/Resources/input/
...    results=${EXECDIR}/Regressie-Testen/Results/

&{REST_API}
...    login_alias=API-REST-LOGIN
...    base_url=http://localhost:8080/
...    expected_responsecode_login=200
 
&{ENDPOINT}
...    bts=api/validate