# PDR 01: De Awb van het analistenportaal komt als versie 2026-01-01 in dit traject

Datum: 2026-12-08

## Status

Vervangen door PDR 03 (2026-12-08)

## Besluit

Dit traject gebruikt de Awb van het analistenportaal als versie 2026-01-01 (`regulation/nl/wet/algemene_wet_bestuursrecht/2026-01-01.yaml`), op schema v0.8.22. Het bestand vervangt de geoogste versie met dezelfde `valid_from`.

## Achtergrond

Team, 8 december 2026: de Awb uit de variant van het analistenportaal in dit traject zetten als versie 2026-01-01, met een beslisrecord in de werkdocumenten.

De regelvoorstellen van dit traject (`01-regelvoorstellen.md`) noemen Handelsregisterbesluit 2008, artikelen 3 tot en met 5: de opgave, de inschrijving en de weigering daarvan. Een inschrijving of een weigering door de Kamer is een beschikking. Op een beschikking haakt de Algemene wet bestuursrecht (Awb) aan: beslistermijn, motivering, bekendmaking, vermelding van het rechtsmiddel en bezwaartermijn.

Op de trajectbranch staan 178 versies van de Awb. Vóór dit besluit had geen daarvan `machine_readable`. Een beschikking uit het Handelsregisterbesluit kreeg daardoor geen procedure en geen Awb-haken.

## Overweging

- De variant van het analistenportaal heeft een `procedure`-blok voor de beschikking en 40 artikelen met `machine_readable`. Een geoogste versie heeft beide niet.
- Het bestand valideert tegen het schema van de branch. Het is ongewijzigd overgenomen, zodat de herkomst na te gaan is.
- Een vervanging van één bestand laat de andere versies en regelingen ongemoeid.

## Details

**Inhoud van de nieuwe versie.**

- `$id: algemene_wet_bestuursrecht`, `valid_from: 2026-01-01`, `bwb_id: BWBR0005537`, url naar de toestand van 1 januari 2026.
- `procedure` met één procedure, `beschikking` (standaard, `legal_character: BESCHIKKING`), in de stappen AANVRAAG, BEHANDELING, BESLUIT, BEKENDMAKING en BEZWAAR.
- 43 artikelen uit de hoofdstukken 2, 3, 4, 6, 7 en 10. Daarvan hebben 40 `machine_readable`; 6:4, 7:3 en 7:12 hebben alleen tekst. Het bestand heeft 31 haken (`hooks`): 19 op de stap BESLUIT of BEKENDMAKING van een beschikking, 6 op het indienen van een aanvraag en 6 op het indienen van een bezwaarschrift.
- Het bestand bevat commentaarregels uit de chronolexografie-PoC.

**Wat verandert ten opzichte van de geoogste versie 2026-01-01.**

- Schema: v0.5.2 wordt v0.8.22.
- Artikelen: 565, opgedeeld in 1745 leden en onderdelen, worden 43, per artikel.
- `machine_readable`: geen wordt 40 artikelen.
- `procedure`: geen wordt de procedure beschikking.
- Aanhef (`preamble`): aanwezig wordt ontbreekt.
- `publication_date`: 2026-01-22 wordt 2026-01-01.

Bij de vervanging vervallen de wettekst van de 522 artikelen die niet in de 43 zitten, de aanhef, artikel 6:8 leden 2 tot en met 4 en de verwijzingen als link in de tekst. De tekst van de 43 artikelen komt verder overeen met de geoogste versies. Artikel 2:10 vermeldt lid 2 als "nog niet in werking getreden"; de oogst laat dat lid weg. Bij 4:5 en 6:6 mist de geoogste versie 2026-01-01 de slotzin van het eerste lid; de nieuwe versie en de latere oogsten hebben die wel.

**Controle.** Het bestand valideert tegen schema v0.8.22, v0.8.24 en v0.8.26 (JSON-schemavalidator, draft-07, YAML ingelezen als YAML 1.2). `procedure` is in v0.8.22 een gedefinieerde eigenschap (RFC-008). `$id`, bestandsnaam en `$schema` volgen de vorm van de andere regelingen op de branch.

**Schaduw door latere versies.** De engine kiest per rekendatum de versie met de laatste `valid_from` op of vóór die datum, ook als die versie geen logica heeft. Procedure en haken komen uit die versie. Zonder rekendatum kiest de engine de nieuwste versie.

- Rekendatum 2026-01-01 tot en met 2026-06-03: versie 2026-01-01 (deze versie) geldt, met logica en procedure.
- Rekendatum 2026-06-04 tot en met 2026-06-30: versie 2026-06-04 geldt, zonder logica en procedure.
- Rekendatum 2026-07-01 tot en met 2026-07-31: versie 2026-07-01 geldt, zonder logica en procedure.
- Rekendatum 2026-08-01 tot en met 2026-08-14: versie 2026-08-01 geldt, zonder logica en procedure.
- Rekendatum vanaf 2026-08-15, en zonder rekendatum: versie 2026-08-15 geldt, zonder logica en procedure.

## Impact

- Datamodel: één bestand in dit traject gewijzigd. Andere versies van de Awb en andere regelingen blijven ongewijzigd.
- Andere componenten: op de branch hebben alleen Handelsregisterwet 2007, versie 2025-07-16 (artikel 11), en Handelsregisterbesluit 2008, versie 2024-10-01 (artikel 3), `machine_readable`. Geen van beide heeft een `legal_character` of een `source.regulation: algemene_wet_bestuursrecht`. De Awb raakt de KVK-regelwerken pas als Hrb 4 en 5 als beschikking zijn gemodelleerd.
- Gebruikers (editor): de nieuwe versie werkt alleen op rekendata van 2026-01-01 tot en met 2026-06-03. Een berekening met een rekendatum in december 2026 krijgt de Awb zonder procedure.
- Niet gedraaid: de validator van de engine (`just validate`).

**Open punten**

- Hoe gaat het traject om met de schaduw door latere versies? Opties:
  1. de KVK-scenario's rekenen op een datum tussen 2026-01-01 en 2026-06-03;
  2. logica en procedure ook in de latere versies opnemen (2026-06-04, 2026-07-01, 2026-08-01, 2026-08-15, of alleen de laatste);
  3. deze versie plaatsen onder `valid_from` 2026-08-15;
  4. de latere geoogste versies uit dit traject halen. Een nieuwe oogst kan ze terugzetten.
- Blijft schema v0.8.22, of gaat het bestand naar v0.8.24 zoals de nieuwste oogsten?
- Moeten de wettekst van de 522 andere artikelen, de aanhef en 6:8 leden 2 tot en met 4 terugkomen?
- Blijven de commentaarregels uit de chronolexografie-PoC staan? Eén regel verwijst naar een review van een PR buiten deze repository.

## Alternatieven

1. **De artikelen met logica en het `procedure`-blok invoegen in de geoogste versie 2026-01-01.** De wettekst van alle 565 artikelen en de aanhef blijven dan staan. Het bestand wijkt dan af van wat is aangeleverd, en het samenvoegen van twee schemaversies (v0.5.2 en v0.8.22) is handwerk. Niet gekozen.
2. **De Awb zelf modelleren in dit traject, artikel voor artikel via de editor.** Dat kost een eigen ronde, terwijl er een getoetste versie ligt. Niet gekozen.
3. **De Awb buiten dit traject laten tot Hrb 4 en 5 zijn gemodelleerd.** De beschikking krijgt dan geen procedure en de Awb-haken zijn niet te toetsen. Niet gekozen.
