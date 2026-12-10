# Scope-bepaling (10-12-2026)

Voorstel voor de afbakening van dit traject. Welke artikelen meedoen, wat de rand is en wat buiten valt. De besluiten liggen bij het team en de jurist; dit document legt ze voor.

## Werkwijze

De afbakening begint bij scenario's uit de toelichting bij de wet. Een situatie die de wetgever beschrijft, laat zien welke artikelen een casus raakt, ook buiten de regelvoorstellen.

1. Bronnen opgehaald van `repository.overheid.nl`: dossier 34 176, Stb. 2015, 349 en Stb. 2024, 52.
2. Per passage een situatie uitgeschreven, met vindplaats en citaat. Elk citaat is woordelijk tegen de bron gecontroleerd.
3. Elke situatie gelegd naast de tekst van BW Boek 2, versie 2026-07-01 (stand: commit `56de87a8fd6`, 10 december 2026).
4. Per situatie de geraakte artikelen bepaald uit de wettekst. Een controle via het spoor van de engine volgt als de scenario's draaien.
5. Waar de toelichting geen situatie geeft en de wettekst wel, staat het scenario erin als eigen scenario.

## Bronnen

- MvT: memorie van toelichting Uitvoeringswet richtlijn jaarrekening (Kamerstukken II 2014/15, 34 176, nr. 3). Deze wet voerde art. 2:395a in, verhoogde de bedragen in 2:396 en 2:397 en verkortte de termijn in 2:394 lid 3.
- NnavV: nota naar aanleiding van het verslag (Kamerstukken II 2014/15, 34 176, nr. 6).
- NvT 2024: nota van toelichting bij het Implementatiebesluit Richtlijn verhoging grensbedragen (Stb. 2024, 52).
- Stb. 2015, 349 (de wet zelf), ter vergelijking.

## Scenario's

Bij elk scenario staat de situatie, de herkomst met citaat, en welke artikelen het raakt. Artikelen uit de regelvoorstellen staan vet. Het diagram onder elk scenario toont de volgorde waarin de situatie door de artikelen gaat. Het diagram volgt de wettekst; een controle met het spoor van de engine volgt als de scenario's draaien.

### Scenario 1: micro op twee opeenvolgende balansdata

- **Situatie.** Een bv voldoet op de balansdatum van dit boekjaar en van het vorige boekjaar aan twee van de drie vereisten voor micro. Het regime voor micro geldt.
- **Herkomst.** MvT bij art. 395a: "Zoals ook geldt voor de categorieën klein, middelgroot en groot, wordt gekeken of de rechtspersoon op twee opeenvolgende balansdata aan twee van deze drie drempels voldoet, om te bepalen of deze als micro-onderneming kwalificeert".
- **Raakt.** **BW 2:395a lid 1**; bedragen: Stb. 2024, 52 art. 1.

```mermaid
flowchart LR
  S["Bv met twee opeenvolgende balansdata"] --> B["Stb. 2024, 52 art. 1: bedragen voor micro"]
  B --> A["BW 2:395a lid 1: twee van de drie vereisten, op beide balansdata"]
  A --> U["Regime voor micro geldt"]
```

### Scenario 2: nieuwe rechtspersoon, eerste boekjaar

- **Situatie.** Een bv is dit jaar opgericht. Er is één balansdatum. De bv voldoet daarop aan de vereisten voor micro (of klein, of middelgroot). Het regime geldt voor het eerste en het tweede boekjaar.
- **Herkomst.** MvT bij art. 398: "Voor nieuwe rechtspersonen wordt voor het bepalen van het toepasselijke jaarrekeningregime alleen gekeken naar de toestand op de balansdatum van het eerste boekjaar."
- **Raakt.** **BW 2:398 lid 1**, **2:395a lid 1**, **2:396 lid 1**, **2:397 lid 1**.

```mermaid
flowchart LR
  S["Nieuwe bv, één balansdatum"] --> A["BW 2:398 lid 1: balansdatum van het eerste boekjaar"]
  A --> B["BW 2:395a, 2:396 of 2:397 lid 1: de vereisten"]
  B --> U["Regime geldt voor het eerste en tweede boekjaar"]
```

### Scenario 3: klein wordt middelgroot in het tweede jaar

- **Situatie.** Een kleine bv overschrijdt twee jaar achter elkaar de grenzen voor klein. Vanaf het tweede jaar geldt het regime voor middelgroot, met accountantscontrole en bestuursverslag.
- **Herkomst.** NvT 2024, paragraaf 3: "In het bijzonder voor de kleine rechtspersonen die in 2023 in het tweede achtereenvolgende jaar middelgroot zijn geworden en volgens het middelgrote regime zouden moeten rapporteren, inclusief een accountantscontrole en het opstellen van een bestuursverslag (die niet verplicht zijn voor kleine rechtspersonen), zou toepassing over 2023 een groot verschil kunnen betekenen."
- **Raakt.** **BW 2:396 lid 1**, **2:397 lid 1**.

```mermaid
flowchart LR
  S["Kleine bv, twee jaar boven de grenzen voor klein"] --> A["BW 2:396 lid 1: op twee opeenvolgende balansdata niet voldaan"]
  A --> B["BW 2:397 lid 1: voldoet aan de vereisten voor middelgroot"]
  B --> U["Regime voor middelgroot geldt"]
```

### Scenario 4: één jaar boven de grens

- **Situatie.** Een micro-bv overschrijdt in één boekjaar twee van de drie grenzen en voldoet het jaar daarna weer. De vraag is welk regime in het tussenjaar en het jaar daarna geldt.
- **Herkomst.** Geen passage gevonden in de toelichting. De situatie volgt uit de wettekst: "op twee opeenvolgende balansdata, zonder onderbreking nadien op twee opeenvolgende balansdata". Eigen scenario.
- **Raakt.** **BW 2:395a lid 1**, **2:396 lid 1**. Zie bevinding 2.

```mermaid
flowchart LR
  S["Micro-bv, één boekjaar boven de grenzen"] --> A["BW 2:395a lid 1: zonder onderbreking nadien"]
  A --> V{"Rechtsvraag: welk regime in het tussenjaar en daarna?"}
  V --> B["BW 2:395a lid 1: micro blijft gelden"]
  V --> C["BW 2:396 lid 1: klein geldt"]
```

### Scenario 5: verhoogde bedragen over boekjaar 2023

- **Situatie.** Een bv past de verhoogde bedragen naar eigen keuze al toe over boekjaar 2023, ook op de cijfers van het vorige boekjaar. Voor boekjaren vanaf 1 januari 2024 gelden de verhoogde bedragen zonder keuze.
- **Herkomst.** NvT 2024: "De aangepaste bedragen zijn van toepassing vanaf boekjaar 2024 en kunnen, naar keuze van de betrokken onderneming, ook worden toegepast over boekjaar 2023." en "Daarbij kunnen de aangepaste grensbedragen ook worden gehanteerd voor de vergelijkende cijfers van het vorige boekjaar."
- **Raakt.** **BW 2:395a lid 1**, **2:396 lid 1**, **2:397 lid 1**, **2:398 lid 4**; Stb. 2024, 52 art. 1 tot en met 4.

```mermaid
flowchart LR
  S["Bv, boekjaar 2023 of later"] --> A["Stb. 2024, 52 art. 4: over welke boekjaren"]
  A --> B["Stb. 2024, 52 art. 1 tot en met 3: de verhoogde bedragen"]
  G["BW 2:398 lid 4: grondslag voor het besluit"] --> B
  B --> C["BW 2:395a, 2:396 en 2:397 lid 1: de vereisten"]
  C --> U["Klasse met de bedragen van dat boekjaar"]
```

### Scenario 6: bv in een groep

- **Situatie.** Een bv is zelf klein genoeg voor micro, maar hoort bij een groep. De cijfers van de groepsmaatschappijen tellen mee. Dit geldt niet als de bv art. 2:408 toepast.
- **Herkomst.** MvT bij art. 395a: "In het tweede lid is geregeld dat de drempelwaarden op geconsolideerde basis worden gemeten. Dit geldt ook bij het bepalen van de andere categorieën rechtspersonen."
- **Raakt.** **BW 2:395a lid 2**, **2:396 lid 2**, **2:397 lid 2**; BW 2:408, 2:24b.

```mermaid
flowchart LR
  S["Bv in een groep"] --> A["BW 2:395a, 2:396 of 2:397 lid 2: groepscijfers tellen mee"]
  A --> V{"Past de bv BW 2:408 toe?"}
  V -->|ja| B["Alleen de eigen cijfers"]
  V -->|nee| C["BW 2:24b: cijfers van de groepsmaatschappijen erbij"]
  B --> D["Lid 1: de vereisten"]
  C --> D
  D --> U["Klasse"]
```

### Scenario 7: de algemene vergadering besluit anders

- **Situatie.** De algemene vergadering besluit binnen zes maanden na het begin van het boekjaar dat de vrijstellingen niet worden toegepast. De bv valt naar de cijfers in een klasse, maar deponeert meer.
- **Herkomst.** MvT bij art. 398: "De vrijstellingen van artikel 396 en 397 zijn van toepassing voor zover de algemene vergadering uiterlijk zes maanden na het begin van het boekjaar niet anders heeft besloten." en "Hetzelfde wordt geregeld voor aandeelhouders van een rechtspersoon die gebruik kan maken van het verlichte regime voor micro-ondernemingen."
- **Raakt.** **BW 2:398 lid 2**.

```mermaid
flowchart LR
  S["Bv valt naar de cijfers in een klasse"] --> A["BW 2:395a, 2:396 of 2:397 lid 1: de klasse"]
  A --> B["BW 2:398 lid 2: besluit van de algemene vergadering binnen zes maanden"]
  B --> U["Vrijstellingen gelden niet, de bv deponeert meer"]
```

### Scenario 8: rechtspersoon die de vrijstellingen niet mag gebruiken

- **Situatie.** Een beursvennootschap, bank, verzekeraar of beleggingsmaatschappij voldoet naar de cijfers aan een kleinere klasse. De vrijstellingen gelden niet. Een participatieonderneming kan geen micro zijn.
- **Herkomst.** MvT bij art. 398: "In het zevende lid worden naast beursvennootschappen de overige organisaties van openbaar belang uitgesloten van het gebruik van de vrijstellingen" en "Dat het regime voor micro-ondernemingen ook niet openstaat voor participatieondernemingen wordt geregeld in een voorgesteld nieuw zesde lid."
- **Raakt.** **BW 2:398 lid 3, 6 en 7**; BW 2:401 lid 1.

```mermaid
flowchart LR
  S["Rechtspersoon voldoet naar de cijfers aan een kleinere klasse"] --> A["BW 2:398 lid 3: beleggingsmaatschappij, BW 2:401 lid 1"]
  S --> B["BW 2:398 lid 7: organisatie van openbaar belang"]
  S --> C["BW 2:398 lid 6: participatieonderneming"]
  A --> U["BW 2:395a tot en met 2:397 gelden niet"]
  B --> U
  C --> W["BW 2:395a geldt niet"]
```

### Scenario 9: wat een micro-bv deponeert

- **Situatie.** Een micro-bv deponeert alleen de beperkte balans.
- **Herkomst.** MvT bij art. 395a: "De publicatieplicht van artikel 394 is beperkt tot de balansinformatie die zij ingevolge het derde en vierde lid dienen op te stellen."
- **Raakt.** **BW 2:395a lid 8**, **2:394 lid 1**.

```mermaid
flowchart LR
  S["Micro-bv"] --> A["BW 2:395a lid 1: micro"]
  A --> B["BW 2:395a lid 8: alleen de beperkte balans"]
  B --> C["BW 2:394 lid 1: deponeren bij het handelsregister"]
  C --> U["Beperkte balans gedeponeerd"]
```

### Scenario 10: wat een kleine bv deponeert

- **Situatie.** Een kleine bv deponeert een beperkte balans en de toelichting.
- **Herkomst.** Geen passage gevonden in deze toelichting. De situatie volgt uit de wettekst van art. 396 lid 8: "Artikel 394" "is slechts van toepassing met betrekking tot een overeenkomstig lid 3 beperkte balans en de toelichting." Eigen scenario.
- **Raakt.** **BW 2:396 lid 8**, **2:394 lid 1**; BW 2:380a.

```mermaid
flowchart LR
  S["Kleine bv"] --> A["BW 2:396 lid 1: klein"]
  A --> B["BW 2:396 lid 8: beperkte balans en toelichting, zonder BW 2:380a"]
  B --> C["BW 2:394 lid 1: deponeren bij het handelsregister"]
  C --> U["Beperkte balans en toelichting gedeponeerd"]
```

### Scenario 11: deponeren binnen acht dagen na vaststelling

- **Situatie.** De algemene vergadering stelt de jaarrekening vast. De bv deponeert binnen acht dagen.
- **Herkomst.** MvT, hoofdstuk 7 van de richtlijn: "In Nederland wordt thans uitgegaan van openbaarmaking van de jaarrekening binnen acht dagen na vaststelling van de jaarrekening (artikel 2:394 lid 1 BW)."
- **Raakt.** **BW 2:394 lid 1**; Handelsregisterwet 2007 art. 19a.

```mermaid
flowchart LR
  S["Algemene vergadering stelt de jaarrekening vast"] --> A["BW 2:394 lid 1: binnen acht dagen na de vaststelling"]
  A --> B["Hrw 19a: wijze van deponeren"]
  B --> U["Jaarrekening gedeponeerd"]
```

### Scenario 12: uiterste termijn van twaalf maanden

- **Situatie.** Twaalf maanden na afloop van het boekjaar is er niets gedeponeerd. De termijn is overschreden.
- **Herkomst.** MvT bij art. 394: "De nieuwe voorgeschreven publicatietermijn heeft tot gevolg dat de uiterste publicatietermijn in het derde lid van artikel 394 van dertien maanden wordt verkort tot twaalf maanden."
- **Raakt.** **BW 2:394 lid 3**.

```mermaid
flowchart LR
  S["Twaalf maanden na afloop van het boekjaar, niets gedeponeerd"] --> A["BW 2:394 lid 3: uiterste termijn"]
  A --> U["Termijn overschreden"]
```

### Scenario 13: jaarrekening niet op tijd vastgesteld

- **Situatie.** De jaarrekening is opgemaakt, maar twee maanden na de termijn voor het opmaken nog niet vastgesteld. Het bestuur deponeert de opgemaakte jaarrekening, met de vermelding dat die nog niet is vastgesteld.
- **Herkomst.** MvT bij art. 394: "Het tweede lid van artikel 394 schrijft voor dat de opgemaakte jaarrekening openbaar moet worden gemaakt indien de jaarrekening niet binnen twee maanden na de termijn voor het opmaken van de jaarrekening is vastgesteld. De termijn voor het opmaken van de jaarrekening is voor NV’s en BV’s vijf maanden na afloop van het boekjaar."
- **Raakt.** **BW 2:394 lid 2**; BW 2:101, 2:210.

```mermaid
flowchart LR
  S["Jaarrekening opgemaakt, nog niet vastgesteld"] --> A["BW 2:101 of 2:210: termijn voor het opmaken"]
  A --> B["BW 2:394 lid 2: twee maanden daarna nog niet vastgesteld"]
  B --> U["Bestuur deponeert de opgemaakte jaarrekening, met vermelding"]
```

### Scenario 14: kleine rechtspersoon zonder winstoogmerk

- **Situatie.** Een kleine rechtspersoon die geen winst beoogt, deponeert niet en stuurt de stukken op verzoek toe.
- **Herkomst.** Geen passage gevonden. Volgt uit de wettekst van art. 396 lid 9. Eigen scenario.
- **Raakt.** **BW 2:396 lid 9**, **2:394**.

```mermaid
flowchart LR
  S["Kleine rechtspersoon zonder winstoogmerk"] --> A["BW 2:396 lid 1: klein"]
  A --> B["BW 2:396 lid 9: stukken op verzoek toezenden of ter inzage"]
  B --> U["BW 2:394 hoeft niet te worden toegepast"]
```

### Scenario 15: stichting of vereniging met een onderneming

- **Situatie.** Een stichting die een onderneming in stand houdt, bepaalt de klasse met het totaal van de eigen activa en met omzet en werknemers van de onderneming.
- **Herkomst.** Geen passage gevonden. Volgt uit de wettekst van art. 398 lid 5. Eigen scenario.
- **Raakt.** **BW 2:398 lid 5**; BW 2:360 lid 3.

```mermaid
flowchart LR
  S["Stichting of vereniging met een onderneming"] --> A["BW 2:360 lid 3: titel 9 geldt bij voldoende netto-omzet van de onderneming"]
  A --> B["BW 2:398 lid 5: eigen activa, omzet en werknemers van de onderneming"]
  B --> C["BW 2:396 en 2:397 lid 1: de vereisten"]
  C --> U["Klasse"]
```

## Wie beslist

Wie een punt beslist, volgt uit het soort vraag.

- **De jurist** beslist over wat de wet zegt: welke lezing geldt, wat een begrip betekent, waar de grondslag ligt. Feedback van de jurist is bindend.
- **Het team** beslist over hoe het traject werkt: wat wordt gemodelleerd en wat een aangeleverd feit blijft, wat naar `03-data-koppelingen` gaat, de volgorde en de rekendatum.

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
  - In de corpus: niet gevonden. Nog te oogsten.
- **BW 2:398 lid 3, 6 en 7 (wie de vrijstellingen niet mag gebruiken), als aangeleverd feit.** Scenario 8. De use case houdt beursvennootschappen, banken en verzekeraars buiten de eerste versie. Voorstel: de check vraagt of de rechtspersoon tot een van deze groepen hoort en geeft dan geen klasse. Beslist: team.
  - In de corpus: het model van art. 398 leest deze feiten uit `richtlijn_2013_34_eu`, `richtlijn_2013_36_eu`, `richtlijn_91_674_eeg` en de Wet op het financieel toezicht. De drie richtlijnen staan niet in de corpus (bevinding 7).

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

### Naar `03-data-koppelingen`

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

Art. 2:395a lid 1 noemt in het corpus € 350.000 en € 700.000. Art. 1 van het besluit in Stb. 2024, 52 verhoogt die tot € 450.000 en € 900.000. De NvT 2024 zegt dat art. 2:398 lid 4 de bedragen voor micro toen nog niet noemde: "Het besluit sorteert voor op deze aanpassing". In versie 2026-07-01 noemt art. 2:398 lid 4 art. 2:395a wel. De artikelen 2:396 en 2:397 hebben in het corpus de verhoogde bedragen in de tekst. Of art. 2:395a op wetten.overheid.nl ook € 350.000 noemt, is nog niet gecontroleerd. Gevolg voor het traject: het besluit van 5 maart 2024 hoort bij de te oogsten regelingen, en het regelwerk haalt het bedrag voor micro daaruit.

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

De engine weigert een wetsbestand boven 1.000.000 bytes. BW Boek 2 versie 2026-07-01 is 1.257.144 bytes (stand `56de87a8fd6`). De editor meldt daarom dat de wet niet kan worden uitgevoerd, en geen scenario op deze wet kan draaien. Op 10 december 2026 gemeld bij regelrecht.

## Niet onderzocht

- De toelichting bij de oorspronkelijke artikelen 2:396 en 2:397 en bij de verhoging van 2006 (Stb. 2006, 474).
- De Wet op de economische delicten en art. 2:248 lid 2.
- De begrippen netto-omzet (art. 2:377 lid 6), gemiddeld aantal werknemers (art. 2:382) en groepsmaatschappij (art. 2:24b).
- Het voorstel voor de Wet implementatie richtlijn duurzaamheidsrapportering, dat art. 2:398 lid 4 wijzigde.
- Het besluit op grond van art. 19a Handelsregisterwet 2007.
