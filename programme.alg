<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description courant="DEBUT_SI" texte=""/>
    <extension extnom="inactif"/>
    <fonction fctcode="" fctetat="inactif"/>
    <F2 F2lignes="" F2etat="inactif" F2para="" F2defaut=""/>
    <repere repcode="-10#10#-10#10#2#2" repetat="inactif"/>
    <param totalAffichages="1000" arrondiAuto="vrai" maxBoucle="500000" nbDecimales="8" totalBoucles="5000000" epaisseurLigne="2" epaisseurPoint="2"/>
    <item algoitem="FONCTIONS_UTILISEES" code="200#declarationfonctions"/>
    <item algoitem="VARIABLES" code="100#declarationsvariables">
        <item algoitem="secret EST_DU_TYPE NOMBRE" code="1#NOMBRE#secret"/>
        <item algoitem="essai EST_DU_TYPE NOMBRE" code="1#NOMBRE#essai"/>
        <item algoitem="nbre EST_DU_TYPE NOMBRE" code="1#NOMBRE#nbre"/>
        <item algoitem="reste EST_DU_TYPE NOMBRE" code="1#NOMBRE#reste"/>
    </item>
    <item algoitem="DEBUT_ALGORITHME" code="101#debutalgo">
        <item algoitem="secret PREND_LA_VALEUR ALGOBOX_ALEA_ENT(1,100)" code="5#secret#ALGOBOX_ALEA_ENT(1,100)#pasliste"/>
        <item algoitem="nbre PREND_LA_VALEUR 0" code="5#nbre#0#pasliste"/>
        <item algoitem="essai PREND_LA_VALEUR 0" code="5#essai#0#pasliste"/>
        <item algoitem="AFFICHER &quot;Devine un nombre entre 1 et 100 (10 essais)&quot;" code="4#Devine un nombre entre 1 et 100 (10 essais)#1"/>
        <item algoitem="TANT_QUE ((essai != secret) ET (nbre &lt; 10)) FAIRE" code="15#(essai != secret) ET (nbre &lt; 10)">
            <item algoitem="DEBUT_TANT_QUE" code="16#debuttantque"/>
            <item algoitem="LIRE essai" code="2#essai#pasliste"/>
            <item algoitem="SI ((essai&lt;1) OU (essai>100)) ALORS" code="6#(essai&lt;1) OU (essai>100)">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="AFFICHER &quot;Nombre hors limites&quot;" code="4#Nombre hors limites#1"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
            </item>
            <item algoitem="nbre PREND_LA_VALEUR nbre+1" code="5#nbre#nbre+1#pasliste"/>
            <item algoitem="reste PREND_LA_VALEUR 10-nbre" code="5#reste#10-nbre#pasliste"/>
            <item algoitem="AFFICHER &quot;Essais restants : &quot;" code="4#Essais restants : #0"/>
            <item algoitem="AFFICHER reste" code="3#reste#1#pasliste"/>
            <item algoitem="SI (essai &lt; secret) ALORS" code="6#essai &lt; secret">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="AFFICHER &quot;Trop petit&quot;" code="4#Trop petit#1"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
            </item>
            <item algoitem="SI (essai > secret) ALORS" code="6#essai > secret">
                <item algoitem="DEBUT_SI" code="7#debutsi"/>
                <item algoitem="AFFICHER &quot;Trop grand&quot;" code="4#Trop grand#1"/>
                <item algoitem="FIN_SI" code="8#finsi"/>
            </item>
            <item algoitem="FIN_TANT_QUE" code="17#fintantque"/>
        </item>
        <item algoitem="SI (essai == secret) ALORS" code="6#essai == secret">
            <item algoitem="DEBUT_SI" code="7#debutsi"/>
            <item algoitem="AFFICHER &quot;Gagné en &quot;" code="4#Gagné en #0"/>
            <item algoitem="AFFICHER nbre" code="3#nbre#0#pasliste"/>
            <item algoitem="AFFICHER &quot; essais !&quot;" code="4# essais !#1"/>
            <item algoitem="FIN_SI" code="8#finsi"/>
            <item algoitem="SINON" code="9#sinon">
                <item algoitem="DEBUT_SINON" code="10#debutsinon"/>
                <item algoitem="AFFICHER &quot;Perdu ! Le nombre était : &quot;" code="4#Perdu ! Le nombre était : #0"/>
                <item algoitem="AFFICHER secret" code="3#secret#1#pasliste"/>
                <item algoitem="FIN_SINON" code="11#finsinon"/>
            </item>
        </item>
    </item>
    <item algoitem="FIN_ALGORITHME" code="102#finalgo"/>
</Algo>
