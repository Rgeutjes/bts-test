*** Settings ***
Resource          functioneletest.resource
Test Setup        Setup REST API

*** Test Cases ***
Plaats Valide Bericht Op Request
    ${response}    Plaats Bericht Op Rest Api VAL VaaS XML    Functioneletest/
    # &{verwachte_attributen}=    Create Dictionary
	# ...    constateringen=[]
	# ...    status=valide
	# ...    berichtId=Valide Bericht Met Bestandsreferentie
	# ...    gebeurtenisId=09069911_Goed
    # Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}

# Plaats Valide Bericht Met Valide XML In Payload
#     ${json}=    Maak JSON Met Keyword
#     ...    payload_bestand=Regressietest/payload_schenkbelasting.xml
#     ...    gebeurtenisId=09069911_Goed
#     ...    berichtId=Valide Bericht Met Payload
#     ...    berichtFormaat=XML
#     ...    belastingJaar=2024
#     ...    achternaam=Jansen
#     ${response}    Plaats Bericht Op Rest Api VAL VaaS XML Met Flexibel Bericht    ${json}    
    # &{verwachte_attributen}=    Create Dictionary
	# ...    constateringen=[]
	# ...    status=valide
    # ...    berichtId=Valide Bericht Met Payload
    # ...    gebeurtenisId=09069911_Goed
    # Controleer Inhoud Van 1 Bericht Van Rest API XML VaaS Op Attribuut Met Wacht    ${response}    ${verwachte_attributen}