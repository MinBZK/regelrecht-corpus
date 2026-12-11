# Samenvatting van de bevindingen (11-12-2026)

Dit werkdocument vat samen wat het traject tot nu toe heeft opgeleverd. De onderbouwing staat in de andere werkdocumenten; achter elk punt staat waar.

## Waar het traject over gaat

De deponeringscheck beantwoordt voor een bv drie vragen: in welke klasse valt de rechtspersoon (micro, klein, middelgroot of groot), wat moet er bij het handelsregister worden gedeponeerd, en wanneer uiterlijk. De regels staan in BW Boek 2 titel 9: art. 2:394 (deponeren en termijnen), 2:395a (micro), 2:396 (klein), 2:397 (middelgroot) en 2:398 (eerste boekjaar, besluit van de algemene vergadering, uitsluitingen).

Het is een wettelijke plicht uit het rechtspersonenrecht. Er is geen bestuursorgaan dat een besluit neemt. Dat heeft een gevolg voor het traject: er is geen orgaan dat de lezing van de wet vaststelt (`06-testbaan-bevindingen-en-rondes`, R-09).

## Stand in het kort

- Drie van de vijf artikelen hebben een model: 2:394, 2:395a en 2:398.
- De check kan in deze stand niet worden vastgesteld: van de 5 fouten zijn er 2 hersteld op 11 december 2026 (F-01 en F-02) en staan er 3 open.
- Daarnaast staan 9 gaten en 11 rechtsvragen open. Er is nog geen jurist aangewezen.
- Lokaal draaien 79 scenario's groen op een ingekorte kopie van de wet. Op de branch en in de editor draait nog geen scenario.

## Wat de modellen goed doen

- De toets voor micro op twee opeenvolgende balansdata, met twee van de drie vereisten, volgt de wettekst (2:395a lid 1).
- De grenzen per vereiste kloppen met de artikeltekst, ook op de grens zelf.
- De cijfers van groepsmaatschappijen tellen mee (2:395a lid 2).
- De termijnen van 2:394 lid 1 tot en met 3 worden berekend zoals de tekst ze geeft.
- Alle 59 rekenstappen noemen een artikel en een lid.
- De tekst van 2:394 en 2:398 in de corpus is gelijk aan de officiële tekst.

Bron: `04-analyse-toets-aan-de-wettekst`, "Wat de wettekst volgt"; `05-testbaan-scenarios-en-mutatietest`.

## De vijf fouten

1. **De artikelen grijpen in de wet op elkaar in, de modellen niet.** Een nieuwe bv in het eerste boekjaar wordt niet als micro aangemerkt, een participatieonderneming wel, en een micro-bv houdt de plicht om het bestuursverslag openbaar te maken. Hersteld op 11 december 2026; de koppeling bevat twee lezingen die bij de jurist liggen (R-10 en R-11). (F-01)
2. **Vijf uitkomsten kunnen leeg blijven zonder dat het model dat aangeeft.** De engine weigerde daardoor de hele wet bij het laden. Hersteld op 11 december 2026. (F-02)
3. **Negen verwijzingen wijzen naar uitkomsten die geen regeling levert**: de Handelsregisterwet 2007, de Wet op het financieel toezicht en drie Europese richtlijnen. (F-03)
4. **Het model rekent voor micro met € 350.000 en € 700.000.** Zie hieronder. (F-04)
5. **De engine weigert BW Boek 2 om de grootte.** Het bestand is 1.257.144 bytes; de grens is 1.000.000. Gemeld bij regelrecht. (F-05)

Bron: `06-testbaan-bevindingen-en-rondes`, "Fouten".

## De bedragen voor micro

Dit is de bevinding met de meeste gevolgen.

- De artikeltekst van 2:395a noemt € 350.000 (balanstotaal) en € 700.000 (netto-omzet).
- Het besluit van 5 maart 2024 (Stb. 2024, 52) verhoogt die bedragen tot € 450.000 en € 900.000, voor boekjaren die beginnen op of na 1 januari 2024, en naar keuze voor 2023.
- Het besluit heeft in de wettenbank geen eigen nummer, voor zover na te gaan. Het is verwerkt als wijziging van BW Boek 2. Bij 2:396 en 2:397 staan de verhoogde bedragen in de artikeltekst. Bij 2:395a staan ze alleen in een redactionele aanvulling, die bij het oogsten wegvalt.
- De oorzaak staat in de nota van toelichting: art. 2:398 lid 4, de grondslag voor zo'n verhoging, noemde 2:395a in maart 2024 nog niet. Dat is op 22 juni 2024 hersteld (Stb. 2024, 174). De tekst van 2:395a is daarna niet aangepast.

Gevolg: er valt geen regeling te oogsten die het bedrag levert. De bedragen voor micro en de regel over boekjaren staan alleen in het Staatsblad. Het team kiest hoe die in de corpus komen; de jurist beantwoordt welke bedragen gelden en op welke grondslag. Tot dan volgt het regelwerk de artikeltekst.

Bron: `02-pakket-afbakening`, bevinding 1; `04-analyse-toets-aan-de-wettekst`, vraag 4; `06-testbaan-bevindingen-en-rondes`, F-04, G-01 en G-04.

## De belangrijkste gaten

- **Art. 2:396 en 2:397 hebben geen model.** De check geeft nu alleen "micro of niet". (G-02)
- **Tien onderdelen die niet te vertalen zijn, zijn nog niet aanvaard.** De engine weigert daardoor in de standaardmodus het artikel. (G-03)
- **De rekendatum is niet gekozen.** Het besluit knoopt aan bij het begin van het boekjaar; de engine rekent per datum. (G-05)
- **Niet opgegeven is iets anders dan nee.** Zonder opgave over het besluit van de algemene vergadering is de uitkomst onbekend. De check stelt die vraag dus altijd. (G-06)
- **De check vraagt wat het handelsregister al heeft**: het balanstotaal van het vorige boekjaar en de rechtsvorm. (G-07)

Bron: `06-testbaan-bevindingen-en-rondes`, "Gaten"; `03-pakket-gegevens`.

## De vragen voor de jurist

1. Wanneer wisselt de klasse? De tekst zegt "zonder onderbreking nadien". (R-01)
2. Gelden lid 7 en lid 8 van 2:395a alleen voor micro? (R-02)
3. Is de laatste dag voor het besluit van de algemene vergadering 30 juni of 1 juli? (R-03)
4. Gelden voor micro de bedragen uit de artikeltekst of die uit het besluit, op welke grondslag, en vanaf welk boekjaar? (R-04)
5. Blijft de plicht van 2:394 lid 2 bestaan na een late vaststelling? (R-05)

Vraag 4 heeft voorrang: zij bepaalt met welk bedrag de check rekent. Zes andere vragen (R-06 tot en met R-11) staan in `06-testbaan-bevindingen-en-rondes`.

Bron: `04-analyse-toets-aan-de-wettekst`, "Vragen voor de jurist".

## Wat is getoetst en hoe

- **Scenario's.** 85 geschreven, alleen voor de drie artikelen met een model, los en in samenhang. 76 groen, 9 geparkeerd; van de 9 worden er 6 rood.
- **Mutatietest.** 133 opzettelijke fouten in de modellen; de scenario's vangen er 83. Van de 50 andere liggen er 36 buiten de afbakening, zijn er 10 geblokkeerd door de verwijzingen zonder doel en hangen er 4 aan een rechtsvraag.
- **Controles.** Schema geslaagd voor de drie artikelen; typecontrole 5 meldingen; 9 verwijzingen zonder doel; tekst vergeleken met de officiële bron.
- **Voorbehoud.** Alles is lokaal gedraaid op een ingekorte kopie, met één correctie en in een modus die doorrekent bij onderdelen die niet te vertalen zijn. Het zijn geen vastgepinde rondes.
- **Niet gedaan.** Begrippen over wetten heen ("micro" in het BW tegenover de Europese mkb-definitie), en de dekking uit het spoor van de engine.

Bron: `05-testbaan-scenarios-en-mutatietest`; `06-testbaan-bevindingen-en-rondes`, "Controles" en "Rondes".

## Besluit over de andere regelingen

De andere regelingen op de branch blijven staan (PDR 01, status Voorgesteld). De branch bevat de hele geoogste corpus; het regelwerk van dit traject staat in één bestand.

Bron: `pdr-01-andere-regelingen-blijven`.

## Wat nu

**In de editor, zonder op iets te wachten**

1. Gedaan op 11 december 2026: de vijf uitkomsten zijn als mogelijk leeg aangemerkt (F-02).
2. Gedaan op 11 december 2026: de koppelingen tussen 2:394, 2:395a en 2:398 (F-01).
3. Art. 2:396 en 2:397 een model geven; de bedragen staan daar in de artikeltekst (G-02).

**Voor het team**

1. Kiezen hoe de bedragen voor micro en de boekjaarregel in de corpus komen (G-04).
2. Een jurist vinden voor de rechtsvragen, met vraag 4 voorop.
3. De rekendatum kiezen (G-05).
4. Beslissen over de onderdelen die niet te vertalen zijn (G-03) en over de negen verwijzingen (F-03).

**Bij regelrecht**

1. De grens van 1 MB (gemeld).
2. De redactionele aanvulling die bij het oogsten wegvalt (nog te melden).

Na de stappen in de editor worden de scenario's en de mutatietest opnieuw gedraaid.
