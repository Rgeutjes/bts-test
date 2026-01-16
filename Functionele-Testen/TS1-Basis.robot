*** Settings ***
Resource          functioneletest.resource
Test Setup        Setup REST API

*** Test Cases ***
Plaats Valide Bericht Met Valide XBRL In XML
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=Functioneletest/payload_schenkbelasting_template-xbrl.xml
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
    ...    bestand=Functioneletest/payload_schenkbelasting_template.xbrl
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
    ...    bestand=Functioneletest/payload_schenkbelasting_template.xml
    ...    achternaam=Jansen
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    	
    ...    status=valide
	...    constateringen=[]
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Bericht Met Niet Valide XBRL In XML | XSD
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=Functioneletest/payload_schenkbelasting_template-xbrl.xml
    ...    startDate=20244-01-01
    ...    DonorSurname=Jan
    ...    RecipientSurname=Jansen
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    
	...    status=niet-valide
	...    constateringen[0].type=1300
	...    constateringen[0].melding=Period elements MUST have a Valid duration element, but start '20244-01-01' is NOT before end '2024-12-31'.
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Bericht Met Niet Valide XBRL | XSD
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=Functioneletest/payload_schenkbelasting_template.xbrl
    ...    startDate=20244-01-01
    ...    DonorSurname=Jan
    ...    RecipientSurname=Jansen
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary    
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    
	...    status=niet-valide
	...    constateringen[0].type=1300
	...    constateringen[0].melding=Period elements MUST have a Valid duration element, but start '20244-01-01' is NOT before end '2024-12-31'.
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Bericht Met Niet Valide XML | XSD
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=Functioneletest/payload_schenkbelasting_template.xml
    ...    belastingJaar=20244
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    	
    ...    status=niet-valide
	...    constateringen=XSD validation incorrect
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Bericht Met Niet Valide XBRL In XML | Karakter
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=Functioneletest/payload_schenkbelasting_template-xbrl.xml
    ...    DonorSurname=Jan
    ...    RecipientSurname=J&nsen
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    
	...    status=niet-valide
	...    constateringen[0].type=1100
	...    constateringen[0].melding=The XML document null could not be read
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Bericht Met Niet Valide XBRL | Karakter
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=Functioneletest/payload_schenkbelasting_template.xbrl
    ...    DonorSurname=Jan
    ...    RecipientSurname=J&nsen
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    
	...    status=niet-valide
	...    constateringen[0].type=1100
	...    constateringen[0].melding=The XML document null could not be read
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Bericht Met Niet Valide XML | Karakter
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=Functioneletest/payload_schenkbelasting_template.xml
    ...    relatienrSWO=aa&&aaa
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    	
    ...    status=niet-valide
	...    constateringen=Character set validation incorrect
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Bericht Met Niet Valide XBRL In XML | Wellformedness
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=Functioneletest/payload_schenkbelasting_template-xbrl.xml
    ...    DonorSurname=Jan
    ...    RecipientSurname=Jansen</
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    
	...    status=niet-valide
	...    constateringen[0].type=1100
	...    constateringen[0].melding=The XML document null could not be read
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Bericht Met Niet Valide XBRL | Wellformedness
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=Functioneletest/payload_schenkbelasting_template.xbrl
    ...    DonorSurname=Jan
    ...    RecipientSurname=Jansen</
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    
	...    status=niet-valide
	...    constateringen[0].type=1100
	...    constateringen[0].melding=The XML document null could not be read
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Bericht Met Niet Valide XML | Wellformedness
    ${json}=    Maak Bericht Met Keyword
    ...    bestand=Functioneletest/payload_schenkbelasting_template.xml
    ...    belastingJaar=2024</
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}   
    &{verwachte_attributen}=    Create Dictionary
    # ...    referentie=09069911 , hoe gaan we dit doen? Dynamisch id. Ophalen?    	
    ...    status=niet-valide
	...    constateringen=XML syntax validation incorrect
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Fout Bericht XBRL In XML Zonder XML/XBRL Verwijzing
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML    functioneletest/payload_schenkbelasting_TechnischeFout-xbrl.xml
    &{verwachte_attributen}=    Create Dictionary
    ...    referentie=Onbekend
	...    status=Onbekend
	...    constateringen[0].type=2000
	...    constateringen[0].melding=Berichtformaat could not be detected.
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Fout Bericht XBRL Zonder XML/XBRL Verwijzing
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML    functioneletest/payload_schenkbelasting_TechnischeFout.xbrl  
    &{verwachte_attributen}=    Create Dictionary
    ...    referentie=Onbekend
	...    status=Onbekend
	...    constateringen[0].type=2000
	...    constateringen[0].melding=Berichtformaat could not be detected.
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

Plaats Fout Bericht XML Zonder XML Verwijzing  # waarom krijg ik een xvn response? Moet die niet eerder al afgekapt worden? 
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML    functioneletest/payload_schenkbelasting_TechnischeFout.xml  
    &{verwachte_attributen}=    Create Dictionary
    ...    referentie=Onbekend
	...    status=Onbekend
	...    constateringen[0].type=2000
	...    constateringen[0].melding=Berichtformaat could not be detected.
    Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}