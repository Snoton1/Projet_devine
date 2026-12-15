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
        <item algoitem="essais EST_DU_TYPE NOMBRE" code="1#NOMBRE#essais"/>
        <item algoitem="maxEssais EST_DU_TYPE NOMBRE" code="1#NOMBRE#maxEssais"/>
    </item>
    <item algoitem="DEBUT_ALGORITHME" code="101#debutalgo">
        <item algoitem="secret PREND_LA_VALEUR floor(random()*100)+1" code="5#secret#floor(random()*100)+1#pasliste"/>
        <item algoitem="proposition PREND_LA_VALEUR 0" code="5#proposition#0#pasliste"/>
        <item algoitem="essais PREND_LA_VALEUR 0" code="5#essais#0#pasliste"/>
        <item algoitem="//Avec 7 essais, on peut toujours gagner en procédant par dichotomie (2^7 = 128 > 100)" code="19#Avec 7 essais, on peut toujours gagner en procédant par dichotomie (2^7 = 128 > 100)"/>
        <item algoitem="maxEssais PREND_LA_VALEUR 7" code="5#maxEssais#7#pasliste"/>
        <item algoitem="AFFICHER &quot;Devine le nombre entre 1 et 100 (7 essais maximum)&quot;" code="4#Devine le nombre entre 1 et 100 (7 essais maximum)#0"/>
        <item algoitem="//On s'arrête si le joueur a trouvé OU s'il n'a plus d'essais" code="19#On s'arrête si le joueur a trouvé OU s'il n'a plus d'essais"/>
        <item algoitem="TANT_QUE (proposition!=secret ET essais&lt;maxEssais) FAIRE" code="15#proposition!=secret ET essais&lt;maxEssais">
            <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque"/>
            <item algoitem="LIRE proposition" code="2#proposition#pasliste"/>
            <item algoitem="//Contrôle de saisie : un nombre hors de 1..100 n'est pas compté comme un essai" code="19#Contrôle de saisie : un nombre hors de 1..100 n'est pas compté comme un essai"/>
            <item algoitem="SI (proposition&lt;1 OU proposition>100) ALORS" code="6#proposition&lt;1 OU proposition>100">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="AFFICHER &quot;Entre 1 et 100 uniquement (essai non compté)&quot;" code="4#Entre 1 et 100 uniquement (essai non compté)#0"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
                <item algoitem="SINON" code="9#sinon">
                    <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                    <item algoitem="essais PREND_LA_VALEUR essais+1" code="5#essais#essais+1#pasliste"/>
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
                    <item algoitem="FIN_SINON" code="11#finsinon"/>
                </item>
            </item>
            <item algoitem="FIN_TANT_QUE" code="17#fintantque"/>
        </item>
        <item algoitem="//Fin de partie : victoire ou défaite" code="19#Fin de partie : victoire ou défaite"/>
        <item algoitem="SI (proposition==secret) ALORS" code="6#proposition==secret">
            <item algoitem="DEBUT_SI" code="7#debutsi"/>
            <item algoitem="AFFICHER &quot;Bravo, tu as trouvé en ce nombre d'essais :&quot;" code="4#Bravo, tu as trouvé en ce nombre d'essais :#0"/>
            <item algoitem="AFFICHER essais" code="3#essais#0#pasliste"/>
            <item algoitem="FIN_SI" code="8#finsi"/>
            <item algoitem="SINON" code="9#sinon">
                <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                <item algoitem="AFFICHER &quot;Perdu ! Le nombre était :&quot;" code="4#Perdu ! Le nombre était :#0"/>
                <item algoitem="AFFICHER secret" code="3#secret#0#pasliste"/>
                <item algoitem="FIN_SINON" code="11#finsinon"/>
            </item>
        </item>
    </item>
    <item algoitem="FIN_ALGORITHME" code="102#finalgo"/>
</Algo>
