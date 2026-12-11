# Scope-bepaling (10-12-2026)

Voorstel voor de afbakening van dit traject. Welke artikelen meedoen, wat de rand is en wat buiten valt. De besluiten liggen bij het team en de jurist; dit document legt ze voor.

## Werkwijze

De afbakening begint bij scenario's uit de toelichting bij de wet. Een situatie die de wetgever beschrijft, laat zien welke artikelen een casus raakt, ook buiten de regelvoorstellen.

1. Bronnen opgehaald van `repository.overheid.nl`: dossier 34 176, Stb. 2015, 349 en Stb. 2024, 52.
2. Per passage een situatie uitgeschreven, met vindplaats en citaat. Elk citaat is woordelijk tegen de bron gecontroleerd.
3. Elke situatie gelegd naast de tekst van BW Boek 2, versie 2026-07-01 (stand: commit `56de87a8fd6`, 10 december 2026).
4. Per situatie de geraakte artikelen bepaald uit de wettekst.
5. Waar de toelichting geen situatie geeft en de wettekst wel, staat het scenario erin als eigen scenario.
6. Voor de artikelen met een model (2:394, 2:395a en 2:398) zijn de situaties uitgeschreven als uitvoerbare scenario's en gedraaid met de engine. De uitkomst staat onder "Wat de scenario's laten zien".

## Bronnen

- MvT: memorie van toelichting Uitvoeringswet richtlijn jaarrekening (Kamerstukken II 2014/15, 34 176, nr. 3). Deze wet voerde art. 2:395a in, verhoogde de bedragen in 2:396 en 2:397 en verkortte de termijn in 2:394 lid 3.
- NnavV: nota naar aanleiding van het verslag (Kamerstukken II 2014/15, 34 176, nr. 6).
- NvT 2024: nota van toelichting bij het Implementatiebesluit Richtlijn verhoging grensbedragen (Stb. 2024, 52).
- Stb. 2015, 349 (de wet zelf), ter vergelijking.

## Scenario's

Bij elk scenario staat de situatie, de herkomst met citaat, en welke artikelen het raakt. Artikelen uit de regelvoorstellen staan vet. Onder "Route" staat de volgorde waarin de situatie door de artikelen gaat. De route volgt de wettekst. Onder "Gedraaid" staat of het scenario als uitvoerbaar scenario bij BW Boek 2 staat en wat de uitkomst is (stand 10 december 2026, lokaal op een ingekorte kopie; zie `05-testbaan-scenarios-en-mutatietest`).

### Scenario 1: micro op twee opeenvolgende balansdata

- **Situatie.** Een bv voldoet op de balansdatum van dit boekjaar en van het vorige boekjaar aan twee van de drie vereisten voor micro. Het regime voor micro geldt.
- **Herkomst.** MvT bij art. 395a: "Zoals ook geldt voor de categorieën klein, middelgroot en groot, wordt gekeken of de rechtspersoon op twee opeenvolgende balansdata aan twee van deze drie drempels voldoet, om te bepalen of deze als micro-onderneming kwalificeert".
- **Raakt.** **BW 2:395a lid 1**; bedragen: Stb. 2024, 52 art. 1.
- **Route.**
  1. Bv met twee opeenvolgende balansdata.
  2. Stb. 2024, 52 art. 1: bedragen voor micro.
  3. BW 2:395a lid 1: twee van de drie vereisten, op beide balansdata.
  4. Uitkomst: regime voor micro geldt.
- **Gedraaid.** Ja, groen. Ook met twee van de drie vereisten en met elke grens afzonderlijk.

### Scenario 2: nieuwe rechtspersoon, eerste boekjaar

- **Situatie.** Een bv is dit jaar opgericht. Er is één balansdatum. De bv voldoet daarop aan de vereisten voor micro (of klein, of middelgroot). Het regime geldt voor het eerste en het tweede boekjaar.
- **Herkomst.** MvT bij art. 398: "Voor nieuwe rechtspersonen wordt voor het bepalen van het toepasselijke jaarrekeningregime alleen gekeken naar de toestand op de balansdatum van het eerste boekjaar."
- **Raakt.** **BW 2:398 lid 1**, **2:395a lid 1**, **2:396 lid 1**, **2:397 lid 1**.
- **Route.**
  1. Nieuwe bv, één balansdatum.
  2. BW 2:398 lid 1: balansdatum van het eerste boekjaar.
  3. BW 2:395a, 2:396 of 2:397 lid 1: de vereisten.
  4. Uitkomst: regime geldt voor het eerste en tweede boekjaar.
- **Gedraaid.** Ja, groen voor art. 2:398 lid 1 afzonderlijk. In samenhang met art. 2:395a geparkeerd: het model van 2:395a leest de uitkomst van 2:398 niet (bevinding 9).

### Scenario 3: klein wordt middelgroot in het tweede jaar

- **Situatie.** Een kleine bv overschrijdt twee jaar achter elkaar de grenzen voor klein. Vanaf het tweede jaar geldt het regime voor middelgroot, met accountantscontrole en bestuursverslag.
- **Herkomst.** NvT 2024, paragraaf 3: "In het bijzonder voor de kleine rechtspersonen die in 2023 in het tweede achtereenvolgende jaar middelgroot zijn geworden en volgens het middelgrote regime zouden moeten rapporteren, inclusief een accountantscontrole en het opstellen van een bestuursverslag (die niet verplicht zijn voor kleine rechtspersonen), zou toepassing over 2023 een groot verschil kunnen betekenen."
- **Raakt.** **BW 2:396 lid 1**, **2:397 lid 1**.
- **Route.**
  1. Kleine bv, twee jaar boven de grenzen voor klein.
  2. BW 2:396 lid 1: op twee opeenvolgende balansdata niet voldaan.
  3. BW 2:397 lid 1: voldoet aan de vereisten voor middelgroot.
  4. Uitkomst: regime voor middelgroot geldt.
- **Gedraaid.** Nee. Art. 2:396 en 2:397 hebben geen model.

### Scenario 4: één jaar boven de grens

- **Situatie.** Een micro-bv overschrijdt in één boekjaar twee van de drie grenzen en voldoet het jaar daarna weer. De vraag is welk regime in het tussenjaar en het jaar daarna geldt.
- **Herkomst.** Geen passage gevonden in de toelichting. De situatie volgt uit de wettekst: "op twee opeenvolgende balansdata, zonder onderbreking nadien op twee opeenvolgende balansdata". Eigen scenario.
- **Raakt.** **BW 2:395a lid 1**, **2:396 lid 1**. Zie bevinding 2.
- **Route.**
  1. Micro-bv, één boekjaar boven de grenzen.
  2. BW 2:395a lid 1: zonder onderbreking nadien.
  3. Rechtsvraag: welk regime geldt in het tussenjaar en daarna?
  4. Lezing a: BW 2:395a lid 1, micro blijft gelden.
  5. Lezing b: BW 2:396 lid 1, klein geldt.
- **Gedraaid.** Geparkeerd. Het scenario legt de lezing van het model vast; die wacht op de jurist (bevinding 2). De twee gevallen die niet van de rechtsvraag afhangen, draaien en zijn groen.

### Scenario 5: verhoogde bedragen over boekjaar 2023

- **Situatie.** Een bv past de verhoogde bedragen naar eigen keuze al toe over boekjaar 2023, ook op de cijfers van het vorige boekjaar. Voor boekjaren vanaf 1 januari 2024 gelden de verhoogde bedragen zonder keuze.
- **Herkomst.** NvT 2024: "De aangepaste bedragen zijn van toepassing vanaf boekjaar 2024 en kunnen, naar keuze van de betrokken onderneming, ook worden toegepast over boekjaar 2023." en "Daarbij kunnen de aangepaste grensbedragen ook worden gehanteerd voor de vergelijkende cijfers van het vorige boekjaar."
- **Raakt.** **BW 2:395a lid 1**, **2:396 lid 1**, **2:397 lid 1**, **2:398 lid 4**; Stb. 2024, 52 art. 1 tot en met 4.
- **Route.**
  1. Bv, boekjaar 2023 of later.
  2. Stb. 2024, 52 art. 4: over welke boekjaren de bedragen gelden.
  3. Stb. 2024, 52 art. 1 tot en met 3: de verhoogde bedragen. Grondslag: BW 2:398 lid 4.
  4. BW 2:395a, 2:396 en 2:397 lid 1: de vereisten.
  5. Uitkomst: de klasse met de bedragen van dat boekjaar.
- **Gedraaid.** Geparkeerd, wordt rood. Het model rekent met de bedragen uit de wettekst; het besluit staat niet in de corpus (bevinding 1).

### Scenario 6: bv in een groep

- **Situatie.** Een bv is zelf klein genoeg voor micro, maar hoort bij een groep. De cijfers van de groepsmaatschappijen tellen mee. Dit geldt niet als de bv art. 2:408 toepast.
- **Herkomst.** MvT bij art. 395a: "In het tweede lid is geregeld dat de drempelwaarden op geconsolideerde basis worden gemeten. Dit geldt ook bij het bepalen van de andere categorieën rechtspersonen."
- **Raakt.** **BW 2:395a lid 2**, **2:396 lid 2**, **2:397 lid 2**; BW 2:408, 2:24b.
- **Route.**
  1. Bv in een groep.
  2. BW 2:395a, 2:396 of 2:397 lid 2: groepscijfers tellen mee.
  3. Past de bv BW 2:408 toe? Zo ja: alleen de eigen cijfers. Zo nee: BW 2:24b, de cijfers van de groepsmaatschappijen erbij.
  4. Lid 1: de vereisten.
  5. Uitkomst: de klasse.
- **Gedraaid.** Ja, groen voor art. 2:395a lid 2: de cijfers van de groep tellen mee, en bij toepassing van art. 2:408 niet. Art. 2:24b is een aangeleverd feit.

### Scenario 7: de algemene vergadering besluit anders

- **Situatie.** De algemene vergadering besluit binnen zes maanden na het begin van het boekjaar dat de vrijstellingen niet worden toegepast. De bv valt naar de cijfers in een klasse, maar deponeert meer.
- **Herkomst.** MvT bij art. 398: "De vrijstellingen van artikel 396 en 397 zijn van toepassing voor zover de algemene vergadering uiterlijk zes maanden na het begin van het boekjaar niet anders heeft besloten." en "Hetzelfde wordt geregeld voor aandeelhouders van een rechtspersoon die gebruik kan maken van het verlichte regime voor micro-ondernemingen."
- **Raakt.** **BW 2:398 lid 2**.
- **Route.**
  1. Bv valt naar de cijfers in een klasse.
  2. BW 2:395a, 2:396 of 2:397 lid 1: de klasse.
  3. BW 2:398 lid 2: besluit van de algemene vergadering binnen zes maanden.
  4. Uitkomst: vrijstellingen gelden niet, de bv deponeert meer.
- **Gedraaid.** Ja, groen voor een besluit op tijd, op 30 juni, een dag te laat en zonder besluit. Het besluit op 1 juli is geparkeerd (bevinding 10).

### Scenario 8: rechtspersoon die de vrijstellingen niet mag gebruiken

- **Situatie.** Een beursvennootschap, bank, verzekeraar of beleggingsmaatschappij voldoet naar de cijfers aan een kleinere klasse. De vrijstellingen gelden niet. Een participatieonderneming kan geen micro zijn.
- **Herkomst.** MvT bij art. 398: "In het zevende lid worden naast beursvennootschappen de overige organisaties van openbaar belang uitgesloten van het gebruik van de vrijstellingen" en "Dat het regime voor micro-ondernemingen ook niet openstaat voor participatieondernemingen wordt geregeld in een voorgesteld nieuw zesde lid."
- **Raakt.** **BW 2:398 lid 3, 6 en 7**; BW 2:401 lid 1.
- **Route.**
  1. Rechtspersoon voldoet naar de cijfers aan een kleinere klasse.
  2. BW 2:398 lid 3: beleggingsmaatschappij waarvoor BW 2:401 lid 1 geldt. Uitkomst: BW 2:395a tot en met 2:397 gelden niet.
  3. BW 2:398 lid 7: organisatie van openbaar belang. Uitkomst: BW 2:395a tot en met 2:397 gelden niet.
  4. BW 2:398 lid 6: participatieonderneming. Uitkomst: BW 2:395a geldt niet.
- **Gedraaid.** Deels. De beursvennootschap is groen. De beleggingsmaatschappij is geparkeerd en wordt rood: het model leest uit richtlijnen die niet in de corpus staan (bevinding 7). De participatieonderneming is in samenhang geparkeerd (bevinding 9).

### Scenario 9: wat een micro-bv deponeert

- **Situatie.** Een micro-bv deponeert alleen de beperkte balans.
- **Herkomst.** MvT bij art. 395a: "De publicatieplicht van artikel 394 is beperkt tot de balansinformatie die zij ingevolge het derde en vierde lid dienen op te stellen."
- **Raakt.** **BW 2:395a lid 8**, **2:394 lid 1**.
- **Route.**
  1. Micro-bv.
  2. BW 2:395a lid 1: micro.
  3. BW 2:395a lid 8: alleen de beperkte balans.
  4. BW 2:394 lid 1: deponeren bij het handelsregister.
  5. Uitkomst: beperkte balans gedeponeerd.
- **Gedraaid.** Ja, groen voor art. 2:395a lid 8 afzonderlijk. In samenhang met art. 2:394 geparkeerd: het model van 2:394 leest de beperking niet (bevinding 9).

### Scenario 10: wat een kleine bv deponeert

- **Situatie.** Een kleine bv deponeert een beperkte balans en de toelichting.
- **Herkomst.** Geen passage gevonden in deze toelichting. De situatie volgt uit de wettekst van art. 396 lid 8: "Artikel 394" "is slechts van toepassing met betrekking tot een overeenkomstig lid 3 beperkte balans en de toelichting." Eigen scenario.
- **Raakt.** **BW 2:396 lid 8**, **2:394 lid 1**; BW 2:380a.
- **Route.**
  1. Kleine bv.
  2. BW 2:396 lid 1: klein.
  3. BW 2:396 lid 8: beperkte balans en toelichting, zonder BW 2:380a.
  4. BW 2:394 lid 1: deponeren bij het handelsregister.
  5. Uitkomst: beperkte balans en toelichting gedeponeerd.
- **Gedraaid.** Nee. Art. 2:396 heeft geen model.

### Scenario 11: deponeren binnen acht dagen na vaststelling

- **Situatie.** De algemene vergadering stelt de jaarrekening vast. De bv deponeert binnen acht dagen.
- **Herkomst.** MvT, hoofdstuk 7 van de richtlijn: "In Nederland wordt thans uitgegaan van openbaarmaking van de jaarrekening binnen acht dagen na vaststelling van de jaarrekening (artikel 2:394 lid 1 BW)."
- **Raakt.** **BW 2:394 lid 1**; Handelsregisterwet 2007 art. 19a.
- **Route.**
  1. Algemene vergadering stelt de jaarrekening vast.
  2. BW 2:394 lid 1: binnen acht dagen na de vaststelling.
  3. Hrw 19a: wijze van deponeren.
  4. Uitkomst: jaarrekening gedeponeerd.
- **Gedraaid.** Ja, groen voor de termijn van acht dagen. De wijze van deponeren is geparkeerd: de Handelsregisterwet 2007 heeft geen model.

### Scenario 12: uiterste termijn van twaalf maanden

- **Situatie.** Twaalf maanden na afloop van het boekjaar is er niets gedeponeerd. De termijn is overschreden.
- **Herkomst.** MvT bij art. 394: "De nieuwe voorgeschreven publicatietermijn heeft tot gevolg dat de uiterste publicatietermijn in het derde lid van artikel 394 van dertien maanden wordt verkort tot twaalf maanden."
- **Raakt.** **BW 2:394 lid 3**.
- **Route.**
  1. Twaalf maanden na afloop van het boekjaar, niets gedeponeerd.
  2. BW 2:394 lid 3: uiterste termijn.
  3. Uitkomst: termijn overschreden.
- **Gedraaid.** Ja, groen.

### Scenario 13: jaarrekening niet op tijd vastgesteld

- **Situatie.** De jaarrekening is opgemaakt, maar twee maanden na de termijn voor het opmaken nog niet vastgesteld. Het bestuur deponeert de opgemaakte jaarrekening, met de vermelding dat die nog niet is vastgesteld.
- **Herkomst.** MvT bij art. 394: "Het tweede lid van artikel 394 schrijft voor dat de opgemaakte jaarrekening openbaar moet worden gemaakt indien de jaarrekening niet binnen twee maanden na de termijn voor het opmaken van de jaarrekening is vastgesteld. De termijn voor het opmaken van de jaarrekening is voor NV’s en BV’s vijf maanden na afloop van het boekjaar."
- **Raakt.** **BW 2:394 lid 2**; BW 2:101, 2:210.
- **Route.**
  1. Jaarrekening opgemaakt, nog niet vastgesteld.
  2. BW 2:101 of 2:210: termijn voor het opmaken.
  3. BW 2:394 lid 2: twee maanden daarna nog niet vastgesteld.
  4. Uitkomst: bestuur deponeert de opgemaakte jaarrekening, met vermelding.
- **Gedraaid.** Ja, groen, ook op de laatste dag van de twee maanden en een dag daarna.

### Scenario 14: kleine rechtspersoon zonder winstoogmerk

- **Situatie.** Een kleine rechtspersoon die geen winst beoogt, deponeert niet en stuurt de stukken op verzoek toe.
- **Herkomst.** Geen passage gevonden. Volgt uit de wettekst van art. 396 lid 9. Eigen scenario.
- **Raakt.** **BW 2:396 lid 9**, **2:394**.
- **Route.**
  1. Kleine rechtspersoon zonder winstoogmerk.
  2. BW 2:396 lid 1: klein.
  3. BW 2:396 lid 9: stukken op verzoek toezenden of ter inzage.
  4. Uitkomst: BW 2:394 hoeft niet te worden toegepast.
- **Gedraaid.** Nee. Art. 2:396 heeft geen model; buiten de afbakening.

### Scenario 15: stichting of vereniging met een onderneming

- **Situatie.** Een stichting die een onderneming in stand houdt, bepaalt de klasse met het totaal van de eigen activa en met omzet en werknemers van de onderneming.
- **Herkomst.** Geen passage gevonden. Volgt uit de wettekst van art. 398 lid 5. Eigen scenario.
- **Raakt.** **BW 2:398 lid 5**; BW 2:360 lid 3.
- **Route.**
  1. Stichting of vereniging met een onderneming.
  2. BW 2:360 lid 3: titel 9 geldt bij voldoende netto-omzet van de onderneming.
  3. BW 2:398 lid 5: eigen activa, omzet en werknemers van de onderneming.
  4. BW 2:396 en 2:397 lid 1: de vereisten.
  5. Uitkomst: klasse.
- **Gedraaid.** Nee. Buiten de afbakening.

## Wat de scenario's laten zien

Stand 10 december 2026. De uitwerking staat in `05-testbaan-scenarios-en-mutatietest`; de toets van de modellen aan de wettekst in `04-analyse-toets-aan-de-wettekst`.

- Bij BW Boek 2 staan 85 uitvoerbare scenario's voor art. 2:394, 2:395a en 2:398. 76 draaien en zijn groen. 9 zijn geparkeerd, elk met de reden erbij.
- De scenario's draaien lokaal op een kopie van de wet met alleen deze drie artikelen. Op het bestand van de branch en in de editor draaien ze nog niet (bevinding 8 en 11).
- De losse artikelen doen wat de scenario's uit de toelichting verwachten: de grenzen voor micro, het eerste en tweede boekjaar, het besluit van de algemene vergadering en de termijnen voor het deponeren.
- De scenario's in samenhang worden rood. De check uit de use case heeft die samenhang nodig (bevinding 9).
- Een mutatietest met 133 opzettelijke fouten in het regelwerk: 83 gevangen. De 50 andere vallen buiten de afbakening (36), zijn geblokkeerd door invoer die ontbreekt (10) of hangen aan een open rechtsvraag (4).

Gevolg voor de afbakening:

- Het voorstel hieronder blijft staan. De scenario's bevestigen dat art. 2:394 lid 1 tot en met 3, 2:395a lid 1, 2 en 8 en 2:398 lid 1 en 2 afzonderlijk uitvoerbaar zijn.
- Er komt één onderdeel bij onder "In": de koppelingen tussen de drie artikelen.
- De leden waarvoor geen scenario's zijn geschreven (2:394 lid 4 tot en met 8, 2:395a lid 4 en 7, 2:398 lid 5) blijven in het model staan en worden niet bewaakt. Komt er een binnen de afbakening, dan horen er scenario's bij.

## Wie beslist

Wie een punt beslist, volgt uit het soort vraag.

- **De jurist** beslist over wat de wet zegt: welke lezing geldt, wat een begrip betekent, waar de grondslag ligt. Feedback van de jurist is bindend.
- **Het team** beslist over hoe het traject werkt: wat wordt gemodelleerd en wat een aangeleverd feit blijft, wat naar `03-pakket-gegevens` gaat, de volgorde en de rekendatum.

De plicht staat in het privaatrecht. Er is geen bestuursorgaan dat over de klasse of de deponering beschikt. De uitkomst van dit traject is een berekening; het bestuur van de rechtspersoon blijft verantwoordelijk.

Open: wie is in dit traject de jurist, en wie aanvaardt de afbakening nu er geen bestuursorgaan is dat de lezing vaststelt?

## Voorstel voor de afbakening

Per onderdeel het voorstel, de reden en wie beslist. Onder "In de corpus" staat wat de trajectbranch bevat (stand 10 december 2026, commit `56de87a8fd6`). Een rekendatum is nog niet gekozen; de jongste versie van BW Boek 2 is 2026-07-01.

### In

- **BW 2:395a lid 1, 2:396 lid 1 en 2:397 lid 1 (de klasse).** Regelvoorstellen; geraakt door scenario 1 tot en met 5. Beslist: team; de lezing van "zonder onderbreking nadien" ligt bij de jurist (bevinding 2).
  - In de corpus: BW Boek 2 versie 2026-07-01 (84 versies, 2002-04-23 tot en met 2026-07-01). Art. 395a met model. Art. 396 en 397 alleen tekst.
- **BW 2:398 lid 1 (eerste en tweede boekjaar).** Regelvoorstel; scenario 2. Beslist: team.
  - In de corpus: art. 398 met model. Het model merkt lid 1, 2, 3 en 4 aan als deels niet te vertalen.
- **BW 2:395a lid 8 en 2:396 lid 8 (wat wordt gedeponeerd).** De check zegt welke stukken openbaar moeten worden; scenario 9 en 10. Voor middelgroot volgt dit uit art. 397 lid 5 en 7. Beslist: team.
  - In de corpus: lid 8 van art. 395a valt onder het model van dat artikel; art. 396 en 397 alleen tekst.
- **BW 2:394 lid 1, 2 en 3 (deponeren en de termijnen).** Regelvoorstel; scenario 11, 12 en 13. Beslist: team.
  - In de corpus: art. 394 met model.
- **Het besluit van 5 maart 2024 (Stb. 2024, 52), voor de bedragen.** De bedragen voor micro staan alleen daar (bevinding 1); het besluit bepaalt ook over welke boekjaren de bedragen gelden (scenario 5). Beslist: team.
  - In de corpus: niet gevonden. Het besluit heeft in de wettenbank geen eigen nummer, voor zover na te gaan (titelzoekdienst van de wettenbank, 10 december 2026; de site zelf was niet bereikbaar). Het is verwerkt als wijziging van art. 2:395a, 2:396 en 2:397 per 13 maart 2024. Het kan daarom niet op de gewone manier worden geoogst; de bron is het Staatsblad. Zie bevinding 1.
- **BW 2:398 lid 3, 6 en 7 (wie de vrijstellingen niet mag gebruiken), als aangeleverd feit.** Scenario 8. De use case houdt beursvennootschappen, banken en verzekeraars buiten de eerste versie. Voorstel: de check vraagt of de rechtspersoon tot een van deze groepen hoort en geeft dan geen klasse. Beslist: team.
  - In de corpus: het model van art. 398 leest deze feiten uit `richtlijn_2013_34_eu`, `richtlijn_2013_36_eu`, `richtlijn_91_674_eeg` en de Wet op het financieel toezicht. De drie richtlijnen staan niet in de corpus (bevinding 7).

- **De koppelingen tussen art. 2:394, 2:395a en 2:398.** Nodig voor de uitkomst van de check; scenario 2, 8 en 9 in samenhang. Beslist: team; herstel in het regelwerk (bevinding 9).
  - In de corpus: ontbreekt. Drie scenario's in samenhang staan geparkeerd.

### Nader bekijken

- **BW 2:395a lid 2, 2:396 lid 2 en 2:397 lid 2 (groep).** Scenario 6. De wet telt de cijfers van groepsmaatschappijen mee. De use case verwijst een bv in een groep door en rekent dan niet. Voorstel: of de bv tot een groep hoort is een aangeleverd feit; bij ja geeft de check geen klasse. Daarmee blijven art. 2:24b en 2:408 buiten het model. Beslist: team; of doorverwijzen volstaat ligt bij de jurist.
  - In de corpus: lid 2 van art. 395a valt onder het model; art. 2:24b en 2:408 alleen tekst.
- **BW 2:398 lid 2 (besluit van de algemene vergadering).** Scenario 7. De klasse verandert niet; wat wordt gedeponeerd wel. Het model merkt "voor zover" aan als niet te vertalen. Beslist: jurist.
  - In de corpus: art. 398 met model.
- **BW 2:101 en 2:210 (termijn voor het opmaken).** Art. 394 lid 2 rekent vanaf de termijn voor het opmaken; scenario 13. Zonder deze artikelen is die termijn een aangeleverd feit. Beslist: team.
  - In de corpus: alleen tekst.
- **De begrippen netto-omzet (2:377 lid 6) en gemiddeld aantal werknemers (2:382).** De use case noemt dat deze begrippen uitleg vragen. Voorstel: de bedragen en het aantal zijn aangeleverde feiten met een vindplaats in deze artikelen. Beslist: jurist.
  - In de corpus: alleen tekst.
- **BW 2:394 lid 5 (ontheffing) en de Awb.** Zie bevinding 6. Beslist: team.
  - In de corpus: Awb 178 versies, geen model. Het Awb-bestand van het kandidaten-traject staat niet op deze branch.

### Naar `03-pakket-gegevens`

- **Het handelsregister.** De rechtsvorm, de datum van oprichting, en uit de gedeponeerde jaarrekening van het vorige boekjaar het balanstotaal en mogelijk de klasse. Welke velden KVK per klasse heeft, is een open vraag uit de use case. Beslist: team.
  - In de corpus: Handelsregisterwet 2007 versie 2025-07-16; art. 19a (elektronisch deponeren) alleen tekst. Het besluit op grond van art. 19a is niet nagezocht.
- **Opgave door de ondernemer.** Balanstotaal, netto-omzet en gemiddeld aantal werknemers van het lopende boekjaar, en van het vorige boekjaar voor zover het handelsregister ze niet heeft. Beslist: team.

### Uit

- **Wet op de economische delicten.** Art. 1 noemt art. 394 derde lid. De check meldt de termijn; de strafbaarstelling rekent niet mee. Beslist: team.
  - In de corpus: versie 2026-11-10, geen model.
- **BW 2:396 lid 9 en 2:398 lid 5 (zonder winstoogmerk; stichting of vereniging).** Scenario 14 en 15. De use case gaat over de bv en de nv. Beslist: team.
  - In de corpus: lid 5 valt onder het model van art. 398; art. 396 alleen tekst.
- **Accountantscontrole (2:393), bestuursverslag (2:391), de groepsvrijstelling (2:403) en art. 2:394 lid 8.** Buiten de eerste versie volgens de use case. Beslist: team.
  - In de corpus: art. 394 lid 8 valt onder het model van art. 394; de andere artikelen alleen tekst.

## Bevindingen

### 1. De bedragen voor micro staan in het besluit

Art. 2:395a lid 1 noemt in het corpus € 350.000 en € 700.000. Art. 1 van het besluit in Stb. 2024, 52 verhoogt die tot € 450.000 en € 900.000. De NvT 2024 zegt dat art. 2:398 lid 4 de bedragen voor micro toen nog niet noemde: "Het besluit sorteert voor op deze aanpassing". In versie 2026-07-01 noemt art. 2:398 lid 4 art. 2:395a wel. De artikelen 2:396 en 2:397 hebben in het corpus de verhoogde bedragen in de tekst. De officiële tekst (toestand 2026-07-01, opgehaald op 10 december 2026) noemt ook € 350.000 en € 700.000, met achter elk bedrag een redactionele aanvulling: "per 13 maart 2024: € 450.000" en hetzelfde voor € 900.000. Die aanvulling ontbreekt in de corpus (`06-testbaan-bevindingen-en-rondes`, G-01).

Art. 2:398 lid 4 noemt art. 2:395a sinds 22 juni 2024 (Stb. 2024, 174, artikel I onder P). Het besluit is van 5 maart 2024 en is daarna niet opnieuw vastgesteld; de tekst van art. 2:395a is niet aangepast. Het besluit heeft in de wettenbank geen eigen nummer, voor zover na te gaan (titelzoekdienst van de wettenbank, 10 december 2026; de site zelf was niet bereikbaar). Het is verwerkt als wijziging van art. 2:395a, 2:396 en 2:397 per 13 maart 2024. Het kan daarom niet op de gewone manier worden geoogst; de bron is het Staatsblad.

Gevolg voor het traject: de bedragen voor klein en middelgroot staan in de artikeltekst en zijn er. Twee dingen staan alleen in het Staatsblad: de bedragen voor micro (art. 1 van het besluit) en de boekjaren waarover de bedragen gelden (art. 4). Het team kiest hoe die in de corpus komen: het besluit met de hand als regeling opnemen, de redactionele aanvulling bij het oogsten bewaren, of de waarden als vastgelegde keuze in het regelwerk. Tot de jurist rechtsvraag 4 heeft beantwoord, volgt het regelwerk de artikeltekst.

### 2. Rechtsvraag: wanneer wisselt de klasse

De wettekst luidt: "op twee opeenvolgende balansdata, zonder onderbreking nadien op twee opeenvolgende balansdata". De NvT 2024 zegt het korter: "Een rechtspersoon valt onder een van die categorieën indien hij gedurende twee opeenvolgende boekjaren aan twee van de drie daarvoor aangegeven criteria voldoet." De toelichting geeft geen voorbeeld van een jaar met een onderbreking (scenario 4). Vraag voor de jurist: welk regime geldt in het jaar van de eerste overschrijding en in het jaar daarna?

### 3. Aantal werknemers: wettekst en toelichting verschillen

De wettekst zegt "minder dan 10", "minder dan 50" en "minder dan 250". De MvT schrijft "maximaal tien werknemers". Het regelwerk volgt de wettekst. Een scenario met 10 werknemers op de grens laat het verschil zien.

### 4. Groot heeft geen eigen artikel

Wie niet onder art. 2:395a, 2:396 of 2:397 valt, is groot. De uitkomst groot is een restuitkomst en volgt uit het niet gelden van de drie artikelen.

### 5. De bedragen hangen af van het boekjaar

Tot en met boekjaar 2022 gelden de oude bedragen, over 2023 naar keuze, vanaf 2024 de nieuwe. Het besluit knoopt aan bij de aanvang van het boekjaar. De engine rekent per peildatum; hoe de aanvang van het boekjaar daarin past, is een vraag voor het regelwerk.

### 6. Randvraag: de ontheffing en de Awb

De artikelen uit de regelvoorstellen en art. 19a Handelsregisterwet 2007 verwijzen niet naar de Awb. De enige route loopt via art. 2:394 lid 5: de ontheffing door de minister, bedoeld in art. 2:58, 2:101 of 2:210. Art. 2:58 lid 5 verklaart daarop afdeling 4.1.3.3 van de Awb van toepassing. Vraag voor het team: valt deze ontheffing binnen het traject? Zo ja, dan is een besluit nodig over de versie van de Awb.

### 7. Gat: het model van art. 398 leest uit regelingen die niet in de corpus staan

Het model van art. 398 haalt vier feiten uit `richtlijn_2013_34_eu`, `richtlijn_2013_36_eu` en `richtlijn_91_674_eeg`. De corpus bevat alleen Nederlandse regelingen. Deze invoer blijft daardoor onbekend, tenzij het feit wordt aangeleverd.

### 8. BW Boek 2 is te groot voor de engine

De engine weigert een wetsbestand boven 1.000.000 bytes. BW Boek 2 versie 2026-07-01 is 1.257.144 bytes (stand `56de87a8fd6`). De editor meldt daarom dat de wet niet kan worden uitgevoerd. Op 10 december 2026 gemeld bij regelrecht. Tot dat is opgelost, draaien de scenario's lokaal op een kopie met alleen art. 394, 395a en 398.

### 9. De drie modellen lezen elkaars uitkomsten niet

De wet laat de artikelen op elkaar ingrijpen: art. 2:398 lid 1 breidt art. 2:395a uit, art. 2:398 lid 3, 6 en 7 sluiten rechtspersonen ervan uit, en art. 2:395a lid 8 beperkt wat art. 2:394 vraagt. De modellen rekenen elk hun eigen uitkomst uit. Gevolg: een nieuwe bv in het eerste boekjaar wordt niet als micro aangemerkt, een participatieonderneming wel, en een micro-bv houdt de plicht om het bestuursverslag openbaar te maken. De check uit de use case ("u bent micro, u deponeert een beperkte balans") vraagt deze samenhang. Zie `04-analyse-toets-aan-de-wettekst`, modelfout 1.

### 10. Rechtsvraag: de laatste dag van de zes maanden

Art. 2:398 lid 2 zegt "uiterlijk zes maanden na het begin van het boekjaar". Het model rekent bij een boekjaar vanaf 1 januari 1 juli als laatste dag. Vraag voor de jurist: is dat 30 juni of 1 juli? Zie `04-analyse-toets-aan-de-wettekst`, vraag 3.

### 11. De modellen kunnen nog niet zonder hulpgrepen worden uitgevoerd

Naast de grootte van het bestand (bevinding 8) zijn er twee oorzaken. Vijf uitkomsten in de modellen van art. 2:394 en 2:398 kunnen leeg blijven zonder dat het model dat aangeeft; de engine weigert de wet daarop. En de onderdelen die de modellen als niet te vertalen aanmerken, zijn nog niet aanvaard; de engine weigert dan het artikel. Het eerste is herstel in het regelwerk, het tweede een besluit van de jurist en het team. Zie `04-analyse-toets-aan-de-wettekst`, modelfout 3 en 7.

### 12. Niet opgegeven is iets anders dan nee

Geeft de rechtspersoon niet op of de algemene vergadering anders heeft besloten, dan is de uitkomst van art. 2:398 lid 2 onbekend. Pas bij de opgave "nee" gelden de vrijstellingen. De check moet deze vraag dus stellen, of de afwezigheid van een besluit moet uit een bron blijken. Zie `03-pakket-gegevens`.

## Niet onderzocht

- De toelichting bij de oorspronkelijke artikelen 2:396 en 2:397 en bij de verhoging van 2006 (Stb. 2006, 474).
- De Wet op de economische delicten en art. 2:248 lid 2.
- De begrippen netto-omzet (art. 2:377 lid 6), gemiddeld aantal werknemers (art. 2:382) en groepsmaatschappij (art. 2:24b).
- Het voorstel voor de Wet implementatie richtlijn duurzaamheidsrapportering, dat art. 2:398 lid 4 wijzigde.
- Het besluit op grond van art. 19a Handelsregisterwet 2007.
