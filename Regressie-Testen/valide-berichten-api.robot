*** Settings ***
Resource          regressietest.resource
Test Setup        Setup REST API

*** Test Cases ***
Plaats Valide Bericht Met Valide XBRL In XML
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=regressietest/payload_schenkbelasting_template-xbrl.xml
    ...    DonorSurname=Jan
    ...    RecipientSurname=Jansen
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    
	...    status=valide
	...    constateringen[0].type=0000
	...    constateringen[0].melding=Uw bericht is succesvol verwerk
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Valide Bericht Met Valide XBRL 
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=regressietest/payload_schenkbelasting_template.xbrl
    ...    DonorSurname=Jan
    ...    RecipientSurname=Jansen
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    
	...    status=valide
	...    constateringen[0].type=0000
	...    constateringen[0].melding=Uw bericht is succesvol verwerk
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Valide Bericht Met Valide XML
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=regressietest/payload_schenkbelasting_template.xml
    ...    achternaam=Jansen
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    	
    ...    status=valide
	...    constateringen=[]
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}