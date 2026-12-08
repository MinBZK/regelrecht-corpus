# PDR 03: De Awb uit de regelrecht-corpus vervangt die van het analistenportaal

Datum: 2026-12-08

## Status

Voorgesteld. Vervangt PDR 01.

## Besluit

Dit traject gebruikt als versie 2026-01-01 van de Awb (`regulation/nl/wet/algemene_wet_bestuursrecht/2026-01-01.yaml`) het bestand uit de corpus van de regelrecht-repository, zoals het op `main` staat op commit `9a4d7c79c`. Het vervangt de Awb van het analistenportaal uit PDR 01.

## Achtergrond

Team, 8 december 2026: overstappen op de Awb uit de regelrecht-corpus, met een nieuwe PDR die PDR 01 herziet.

Aanleiding is een test van dezelfde dag. De scenario's van dit traject en die van de chronolexografie-PoC zijn gedraaid met beide versies van de Awb:

- De Awb van PDR 01 kent geen beroep bij de bestuursrechter (hoofdstuk 8) en ook de artikelen 6:21, 6:23, 7:1 en 7:12 niet. De NvT bij artikel 5 van het Handelsregisterbesluit 2008 noemt bezwaar en beroep.
- De scenario's van de chronolexografie-PoC slagen met de Awb uit de regelrecht-corpus 83 van de 83 keer, met de Awb van PDR 01 47 van de 83 keer. De andere 36 lopen vast op de ontbrekende artikelen en op andere namen voor dezelfde uitkomst.

## Overweging

- De Awb uit de regelrecht-corpus heeft de volledige wettekst en de procedures beschikking en beroep. Beroep is daarmee door te rekenen.
- Het bestand wordt bijgehouden in de regelrecht-repository (PR #2163, gemerged op 4 december 2026; #2168 en #2172, gemerged op 5 december 2026). Een kopie van het analistenportaal heeft geen onderhoud.
- Dit traject gebruikt dan dezelfde namen voor de uitkomsten van de Awb als de andere regelwerken en scenario's in RegelRecht.
- De scenario's van dit traject hebben de 26 artikelen die alleen de Awb van PDR 01 modelleert niet nodig.

## Details

**Bron.** Repository NederlandseDigitaleDienst/regelrecht, pad `corpus/regulation/nl/wet/algemene_wet_bestuursrecht/2026-01-01.yaml`, `main` op commit `9a4d7c79c`. Het bestand is daar het laatst gewijzigd in commit `43a4be920` (PR #2172). Het is ongewijzigd overgenomen.

**Inhoud.**

- `$id: algemene_wet_bestuursrecht`, `valid_from: 2026-01-01`, `publication_date: 2025-12-23`, schema v0.8.25, met aanhef.
- 565 artikelen, de volledige tekst die gold vanaf 1 januari 2026.
- 23 artikelen met `machine_readable`: 2:8, 3:41, 3:45, 3:46, 3:47, 4:2, 4:13, 6:5, 6:7, 6:8, 6:9, 6:21, 6:23, 7:1, 7:10, 7:11, 7:12, 8:70, 8:72, 8:79, 8:84, 8:87 en 10:10.
- 15 haken (`hooks`) in 13 artikelen.
- Twee procedures: `beschikking` (AANVRAAG, BEHANDELING, BESLUIT, BEKENDMAKING, BEZWAAR) en `beroep` (BEROEP, UITSPRAAK, TOEZENDING).
- Verwijzingen met `source` gaan alleen naar de Awb zelf.

**Wat verandert ten opzichte van PDR 01.**

- Schema: v0.8.22 wordt v0.8.25.
- Artikelen: 43 worden 565; de aanhef komt terug.
- Artikelen met `machine_readable`: 40 worden 23.
- Procedures: beschikking wordt beschikking en beroep.
- Andere namen voor dezelfde uitkomst: 6:7 geeft `termijn_weken` (was `bezwaartermijn_weken`), 6:9 geeft `bezwaar_of_beroepschrift_tijdig_ingediend` (was `bezwaarschrift_tijdig_ingediend`).
- Vervallen modellen: 2:10, 2:11, 2:13, 2:16, 2:19, 2:21, 2:22, 2:23, 3:2, 3:4, 4:5, 4:7, 4:15, 4:25, 4:34, 4:52, 4:86, 4:87, 4:89, 4:93, 4:97, 4:98, 4:99, 6:6, 6:11 en 7:2. Hun wettekst blijft staan.
- Scenario 10 in `handelsregisterbesluit_2008/scenarios/opgave-en-inschrijving.feature` toetst `termijn_weken`.

**Controle.**

- Het bestand valideert tegen schema v0.8.25 (JSON-schemavalidator, YAML ingelezen als YAML 1.2).
- BDD-runner van de engine (regelrecht `main` `9a4d7c79c`), minicorpus met Handelsregisterwet 2007 versie 2025-07-16, Handelsregisterbesluit 2008 versie 2024-10-01 en deze Awb, rekendatum 1 maart 2026: de 13 scenario's van dit traject slagen. Scenario 10 geeft motivering vereist (3:46) en een bezwaartermijn van zes weken (6:7).
- De scenario's van de chronolexografie-PoC slagen met deze Awb 83 van de 83 keer.

## Impact

- Datamodel: één bestand in dit traject vervangen. Andere versies van de Awb en andere regelingen blijven ongewijzigd (PDR 02).
- Andere componenten: Hrb 4 en 5 zijn beschikkingen; de procedure beschikking en de haken van 3:46 en 6:7 haken daarop aan. Beroep is nu te modelleren en te toetsen.
- Gebruikers (editor): het rekenvenster verandert niet. De geoogste versies 2026-06-04, 2026-07-01, 2026-08-01 en 2026-08-15 hebben geen logica en gaan op hun rekendata voor deze versie. De scenario's rekenen op 1 maart 2026 (besluit van het team, 8 december 2026).
- Ontwikkelteam: de kopie in dit traject loopt achter zodra de Awb in de regelrecht-repository verandert.
- Niet gedraaid: de validator van de engine (`just validate`).

**Open punten**

- Hoe gaat het traject om met de schaduw door de latere geoogste versies? De opties uit PDR 01 gelden nog: rekenen op een datum tussen 2026-01-01 en 2026-06-03, logica in de latere versies opnemen, of de latere versies uit het traject halen.
- Wie werkt de kopie bij als de Awb in de regelrecht-repository verandert, en wanneer?
- Moeten de 26 modellen die alleen de Awb van PDR 01 had, via een PR naar de Awb in de regelrecht-repository?

## Alternatieven

1. **De Awb van het analistenportaal houden (PDR 01).** Beroep is dan niet door te rekenen, en de namen van de uitkomsten wijken af van de rest van RegelRecht. Niet gekozen.
2. **Beide versies samenvoegen.** Het traject houdt dan alle modellen. Twee schemaversies samenvoegen is handwerk, en de herkomst van het bestand is dan niet meer na te gaan. Niet gekozen.
3. **De geoogste Awb zonder logica gebruiken.** De beschikking krijgt dan geen procedure en de Awb-haken zijn niet te toetsen. Niet gekozen.
