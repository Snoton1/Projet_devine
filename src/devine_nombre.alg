<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description texte="" courant="AFFICHER &quot;Bravo, tu as trouvé !&quot;"/>
    <extension extnom="inactif"/>
    <fonction fctcode="" fctetat="inactif"/>
    <F2 F2defaut="" F2lignes="" F2etat="inactif" F2para=""/>
    <repere repetat="inactif" repcode="-10#10#-10#10#2#2"/>
    <param totalAffichages="1000" arrondiAuto="vrai" totalBoucles="5000000" epaisseurLigne="2" maxBoucle="500000" epaisseurPoint="2" nbDecimales="8"/>
    <item algoitem="FONCTIONS_UTILISEES" code="200#declarationfonctions"/>
    <item algoitem="VARIABLES" code="100#declarationsvariables">
        <item algoitem="secret EST_DU_TYPE NOMBRE" code="1#NOMBRE#secret"/>
        <item algoitem="proposition EST_DU_TYPE NOMBRE" code="1#NOMBRE#proposition"/>
    </item>
    <item algoitem="DEBUT_ALGORITHME" code="101#debutalgo">
        <item algoitem="secret PREND_LA_VALEUR floor(random()*100)+1" code="5#secret#floor(random()*100)+1#pasliste"/>
        <item algoitem="//On initialise proposition à 0 pour entrer dans la boucle (le secret vaut au moins 1)" code="19#On initialise proposition à 0 pour entrer dans la boucle (le secret vaut au moins 1)"/>
        <item algoitem="proposition PREND_LA_VALEUR 0" code="5#proposition#0#pasliste"/>
        <item algoitem="AFFICHER &quot;Devine le nombre entre 1 et 100&quot;" code="4#Devine le nombre entre 1 et 100#0"/>
        <item algoitem="//On répète tant que le joueur n'a pas trouvé" code="19#On répète tant que le joueur n'a pas trouvé"/>
        <item algoitem="TANT_QUE (proposition!=secret) FAIRE" code="15#proposition!=secret">
            <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque"/>
            <item algoitem="LIRE proposition" code="2#proposition#pasliste"/>
            <item algoitem="SI (proposition&lt;secret) ALORS" code="6#proposition&lt;secret">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="AFFICHER &quot;C'est plus grand&quot;" code="4#C'est plus grand#0"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
            </item>
            <item algoitem="SI (proposition>secret) ALORS" code="6#proposition>secret">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="AFFICHER &quot;C'est plus petit&quot;" code="4#C'est plus petit#0"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
            </item>
            <item algoitem="FIN_TANT_QUE" code="17#fintantque"/>
        </item>
        <item algoitem="AFFICHER &quot;Bravo, tu as trouvé !&quot;" code="4#Bravo, tu as trouvé !#0"/>
    </item>
    <item algoitem="FIN_ALGORITHME" code="102#finalgo"/>
</Algo>
