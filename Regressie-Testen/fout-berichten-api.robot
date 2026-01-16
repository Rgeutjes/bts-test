*** Settings ***
Resource          regressietest.resource
Test Setup        Setup REST API

*** Test Cases ***
Plaats Fout Bericht XBRL In XML Zonder XML/XBRL Verwijzing
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML    regressietest/payload_schenkbelasting_TechnischeFout-xbrl.xml
    &{verwachte_attributen}=    Create Dictionary
    ...    referentie=Onbekend
	...    status=Onbekend
	...    constateringen[0].type=2000
	...    constateringen[0].melding=Berichtformaat could not be detected.
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Fout Bericht XBRL Zonder XML/XBRL Verwijzing
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML    regressietest/payload_schenkbelasting_TechnischeFout.xbrl  
    &{verwachte_attributen}=    Create Dictionary
    ...    referentie=Onbekend
	...    status=Onbekend
	...    constateringen[0].type=2000
	...    constateringen[0].melding=Berichtformaat could not be detected.
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Fout Bericht XML Zonder XML Verwijzing  # waarom krijg ik een xvn response? Moet die niet eerder al afgekapt worden? 
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML    regressietest/payload_schenkbelasting_TechnischeFout.xml  
    &{verwachte_attributen}=    Create Dictionary
    ...    referentie=Onbekend
	...    status=Onbekend
	...    constateringen[0].type=2000
	...    constateringen[0].melding=Berichtformaat could not be detected.
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}