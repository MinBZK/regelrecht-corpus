# Scenario's en mutatietest (10-12-2026)

Dit werkdocument beschrijft welke scenario's bij BW 2:394, 2:395a en 2:398 staan, of ze draaien, en hoe goed ze het regelwerk bewaken. Het is geschreven voor de jurist en de beleidsmedewerker.

## Wat dit document is

- **Een scenario** is een uitgewerkt geval met een verwachte uitkomst. Voorbeeld: een bv met € 300.000 aan activa, € 600.000 omzet en vijf werknemers, twee jaar achter elkaar, is micro. De engine rekent het geval door met het regelwerk. Komt de uitkomst overeen, dan is het scenario groen.
- **Een mutatietest** vraagt of de scenario's scherp genoeg zijn. De test brengt met opzet één fout aan in het regelwerk, bijvoorbeeld "minder dan 10" wordt "10 of minder", en draait alle scenario's opnieuw. Wordt er een scenario rood, dan is de fout gevangen. Blijft alles groen, dan had niemand de fout gemerkt: op die plek ontbreekt een scenario.

Groene scenario's zeggen dat het regelwerk doet wat de scenario's verwachten. De mutatietest zegt hoeveel van het regelwerk de scenario's bewaken. Geen van beide zegt dat het regelwerk de wet juist weergeeft; dat is de vraag van `04-analyse-toets-aan-de-wettekst`.

## Uitkomst

De cijfers hieronder zijn de stand van 10 december 2026 (ronde 2). Op 11 december 2026 zijn de koppelingen tussen de drie artikelen gelegd en zijn de vijf uitkomsten als mogelijk leeg aangemerkt. Daarna: 79 scenario's groen, 6 geparkeerd, mutatietest 93 van 136 gevangen (`06-testbaan-bevindingen-en-rondes`, ronde 3).

- **85 scenario's** in vier bestanden bij BW Boek 2.
- **76 draaien en zijn groen.**
- **9 zijn geparkeerd**, elk met de reden erbij. Zes daarvan worden rood als ze draaien. Drie zijn groen en leggen een lezing vast die de jurist nog moet bevestigen.
- **Mutatietest: 133 opzettelijke fouten, 83 gevangen, 50 niet.** Van de 50 vallen er 36 buiten de afbakening, 10 zijn geblokkeerd en 4 hangen aan een open rechtsvraag. Binnen de afbakening is er geen fout die ongemerkt blijft zonder dat de reden bekend is.

## Onder welke voorwaarden dit is gedraaid

De scenario's draaien nog niet op de wet zoals zij op de branch staat. Vier dingen zijn anders; elk is een bevinding die opgelost moet worden.

1. **Ingekorte kopie.** De engine weigert een wetsbestand boven 1.000.000 bytes; BW Boek 2 is 1.257.144 bytes. De run gebruikt een kopie met alleen art. 394, 395a en 398 (92.800 bytes). Gemeld bij regelrecht op 10 december 2026.
2. **Eén correctie in de kopie.** De engine weigert de wet ook op de typecontrole (`04-analyse-toets-aan-de-wettekst`, modelfout 3). In de kopie zijn vijf uitkomsten daarvoor aangepast. Op de branch is niets gewijzigd.
3. **Doorrekenen ondanks open onderdelen.** De modellen noemen onderdelen die niet te vertalen zijn en die nog niet zijn aanvaard. De scenario's zetten de engine in een modus die dan toch doorrekent (modelfout 7).
4. **Rekendatum.** Nog niet gekozen. De scenario's gebruiken 1 juli 2026, de ingangsdatum van de gebruikte versie.

Een uitkomst geldt pas als de scenario's op het bestand van de branch draaien, in de editor.

Gedraaid met de engine van regelrecht, stand `c9a122ff2` (10 december 2026), tegen BW Boek 2 versie 2026-07-01, stand `56de87a8fd6`.

## De scenario's

De herkomst staat per scenario in het bestand zelf: een scenario uit `02-pakket-afbakening` met het citaat uit de toelichting, of een eigen scenario uit de wettekst.

### BW 2:395a, micro (38 draaien, 2 geparkeerd)

- Drie vereisten, of twee van de drie, op twee opeenvolgende balansdata: micro.
- Eén van de drie: geen micro. Voor elk vereiste en voor elk van de twee balansdata.
- De grenzen. € 350.000 aan activa telt als voldaan, één cent meer niet. Hetzelfde voor de omzet van € 700.000. Negen werknemers is voldaan, tien niet. Voor elk van de twee balansdata.
- Alleen op de laatste balansdatum voldaan en nog geen micro: geen micro.
- Was micro en voldoet op beide balansdata: micro. Was micro en voldoet twee keer niet: geen micro.
- De cijfers van groepsmaatschappijen tellen mee; bij toepassing van art. 2:408 niet. Voor activa, omzet en werknemers en voor elk van de twee balansdata.
- De micro-rechtspersoon maakt alleen de beperkte balans openbaar; wie geen micro is, heeft die beperking niet.
- Geparkeerd: de verhoogde bedragen uit het besluit van 5 maart 2024 (wordt rood), en één jaar boven de grenzen na een jaar als micro (rechtsvraag 1).

### BW 2:398, eerste boekjaar en uitsluitingen (27 draaien, 3 geparkeerd)

- Eerste en tweede boekjaar met voldaan op de eerste balansdatum: het artikel geldt. Derde boekjaar, of niet voldaan: geldt niet. Voor art. 395a, 396 en 397.
- Besluit van de algemene vergadering: op tijd, op 30 juni, een dag te laat, en niet anders besloten. Voor art. 395a, 396 en 397.
- Geen besluit genomen: de vrijstellingen gelden. Niet opgegeven of er een besluit is: de uitkomst is onbekend.
- Een beursvennootschap: art. 395a tot en met 397 gelden niet.
- Geparkeerd: de beleggingsmaatschappij (wordt rood, het model leest uit richtlijnen die niet in de corpus staan), en twee scenario's over de laatste dag van de zes maanden (rechtsvraag 3).

### BW 2:394, deponeren en termijnen (11 draaien, 1 geparkeerd)

- Vastgesteld op 15 juni: openbaar maken uiterlijk 23 juni, met de dag van vaststelling vermeld.
- Boekjaar tot en met 31 december 2025: openbaar uiterlijk 31 december 2026.
- Niet vastgesteld en de twee maanden na de termijn voor het opmaken zijn om: de opgemaakte jaarrekening moet openbaar, met de vermelding dat zij nog niet is vastgesteld. Lopen de twee maanden nog: geen plicht.
- Vastgesteld op de laatste dag van de twee maanden: op tijd. Een dag later: te laat.
- De taal van de jaarrekening: vier gevallen.
- Geparkeerd: de wijze van deponeren volgens art. 19a Handelsregisterwet 2007 (wordt rood, die wet heeft geen model).

### De artikelen in samenhang (3 geparkeerd)

- Een nieuwe bv in het eerste boekjaar is micro op grond van art. 2:398 lid 1.
- Een participatieonderneming die naar de cijfers micro zou zijn, is het niet.
- Een micro-bv hoeft het bestuursverslag niet openbaar te maken.

Alle drie worden rood. De modellen lezen elkaars uitkomsten niet (`04-analyse-toets-aan-de-wettekst`, modelfout 1). Tot die koppelingen in het regelwerk staan, heeft een scenario in samenhang geen route door de modellen.

Stand 11 december 2026: de koppelingen staan in het regelwerk en de drie scenario's draaien groen. De koppeling bevat twee lezingen die bij de jurist liggen (`06-testbaan-bevindingen-en-rondes`, R-10 en R-11).

## De mutatietest

### Hoe het werkt

Het script brengt één wijziging tegelijk aan in het regelwerk van de kopie en draait dan de 76 scenario's. De engine van regelrecht rekent; het script maakt alleen de wijzigingen en telt. De wijzigingen zijn van deze soorten:

- een grens verschuift: "niet meer dan" wordt "minder dan", of omgekeerd;
- "en" wordt "of", of omgekeerd;
- optellen wordt aftrekken;
- een getal in het regelwerk wordt één hoger: een bedrag, een termijn, een aantal;
- een toets op "ja" wordt een toets op "nee".

### Uitkomst per artikel

- **BW 2:395a**: 51 wijzigingen, 44 gevangen, 7 niet.
- **BW 2:398**: 39 wijzigingen, 23 gevangen, 16 niet.
- **BW 2:394**: 43 wijzigingen, 16 gevangen, 27 niet.

### Wat niet gevangen is, en waarom

**Hangt aan een open rechtsvraag (4).** Een scenario dat deze plekken bewaakt, legt een lezing vast. Dat wacht op de jurist.

- 2:395a lid 1: of wie micro was, het blijft na één jaar boven de grenzen (1 wijziging; rechtsvraag 1).
- 2:398 lid 2: of de laatste dag van de zes maanden meetelt (3 wijzigingen; rechtsvraag 3).

**Geblokkeerd (10).** De scenario's kunnen niet draaien, omdat het model uit regelingen leest die niet in de corpus staan.

- 2:398 lid 3, 6 en 7: de uitgesloten rechtspersonen.

**Buiten de afbakening (36).** Voor deze leden zijn geen scenario's geschreven; `02-pakket-afbakening` en `03-pakket-gegevens` houden ze buiten de check.

- 2:394: gerechtelijke vernietiging (lid 2, tweede volzin), bestuursverslag en terinzagelegging (lid 4), bewaartermijn en gegevensdragers (lid 6), de beursvennootschap (lid 8). Samen 27.
- 2:395a: de naamloze vennootschap (lid 4, tweede zin) en de fiscale grondslagen (lid 7). Samen 6.
- 2:398: de stichting of vereniging (lid 5). 3.

Komt een van deze leden alsnog binnen de afbakening, dan horen er scenario's bij.

### Wat de test niet doet

- De test bewijst niet dat het regelwerk de wet volgt. Een scenario met een verkeerde verwachting vangt de fout en is toch onjuist.
- De wijzigingen zijn van vijf eenvoudige soorten. Een onderdeel dat helemaal ontbreekt in het regelwerk, vindt deze test niet; dat is werk van `04-analyse-toets-aan-de-wettekst`.
- De test van regelrecht zelf (constructiemutatie) werkt alleen op de fictieve testwetten van de engine en laat de corpus ongemoeid. Deze test is daarom met een eigen script gedraaid, buiten de branch.
- Art. 2:396 en 2:397 hebben geen model en doen niet mee.

## Wat hierna nodig is

1. De engine laadt BW Boek 2 (issue bij regelrecht). De vijf uitkomsten van modelfout 3 zijn op 11 december 2026 hersteld. Dan kunnen de scenario's in de editor draaien.
2. De jurist beantwoordt rechtsvraag 1 en 3. Dan kunnen de drie geparkeerde scenario's aan of worden ze aangepast.
3. Gedaan op 11 december 2026: de koppelingen tussen de drie artikelen staan in het regelwerk en de scenario's in samenhang staan aan.
4. De jurist beantwoordt rechtsvraag 4 en het team kiest hoe de bedragen voor micro en de boekjaarregel in de corpus komen (`06-testbaan-bevindingen-en-rondes`, G-04).
5. Art. 2:396 en 2:397 krijgen een model, met scenario's voor klein en middelgroot.
6. Daarna de mutatietest opnieuw.
