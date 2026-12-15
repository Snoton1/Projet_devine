<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description texte="" courant="FIN_SINON"/>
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
        <item algoitem="//Tirage du nombre mystère : random() donne un décimal entre 0 et 1" code="19#Tirage du nombre mystère : random() donne un décimal entre 0 et 1"/>
        <item algoitem="//*100 puis floor (partie entière) puis +1 donne un entier de 1 à 100" code="19#*100 puis floor (partie entière) puis +1 donne un entier de 1 à 100"/>
        <item algoitem="secret PREND_LA_VALEUR floor(random()*100)+1" code="5#secret#floor(random()*100)+1#pasliste"/>
        <item algoitem="AFFICHER &quot;Devine le nombre entre 1 et 100&quot;" code="4#Devine le nombre entre 1 et 100#0"/>
        <item algoitem="LIRE proposition" code="2#proposition#pasliste"/>
        <item algoitem="SI (proposition==secret) ALORS" code="6#proposition==secret">
            <item algoitem="DEBUT_SI" code="7#debutsi"/>
            <item algoitem="AFFICHER &quot;Bravo !&quot;" code="4#Bravo !#0"/>
            <item algoitem="FIN_SI" code="8#finsi"/>
            <item algoitem="SINON" code="9#sinon">
                <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                <item algoitem="AFFICHER &quot;Raté&quot;" code="4#Raté#0"/>
                <item algoitem="FIN_SINON" code="11#finsinon"/>
            </item>
        </item>
    </item>
    <item algoitem="FIN_ALGORITHME" code="102#finalgo"/>
</Algo>
