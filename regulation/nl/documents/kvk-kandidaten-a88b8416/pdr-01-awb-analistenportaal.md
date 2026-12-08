# PDR 01: De Awb van het analistenportaal komt als versie 2026-01-01 in dit traject

Datum: 2026-12-08

## Status

Voorgesteld

## Herkomst

- Team, 8 december 2026: de Awb uit de variant van het analistenportaal in dit traject zetten als versie 2026-01-01, met een beslisrecord in de werkdocumenten.
- Regelvoorstellen van dit traject (`01-regelvoorstellen.md`): Hrb 3, 4 en 5 (opgave, inschrijven of weigeren).

## Context

De regelvoorstellen van dit traject noemen Handelsregisterbesluit 2008, artikelen 3 tot en met 5: de opgave, de inschrijving en de weigering daarvan. Een inschrijving of een weigering van de Kamer is een beschikking. Op een beschikking haakt de Algemene wet bestuursrecht (Awb) aan: beslistermijn, motivering, bekendmaking, vermelding van het rechtsmiddel en bezwaartermijn.

Op de trajectbranch staan 178 geoogste versies van de Awb. Geen daarvan heeft `machine_readable`. Een beschikking uit het Handelsregisterbesluit krijgt daardoor geen procedure en geen Awb-haken.

De variant van het analistenportaal bevat een Awb met logica: een `procedure`-blok voor de beschikking en 40 artikelen met `machine_readable`.

## Besluit

1. De Awb uit de variant van het analistenportaal komt in dit traject als `regulation/nl/wet/algemene_wet_bestuursrecht/2026-01-01.yaml`. Het bestand vervangt de geoogste versie met dezelfde `valid_from`.
2. Het bestand blijft op schema v0.8.22, zoals het is aangeleverd.
3. Hoe de latere geoogste versies (vanaf 2026-06-04) met deze versie samengaan, is nog niet besloten. De opties staan onder Alternatieven en Open punten.

## Details

**Inhoud van de nieuwe versie.**

- `$id: algemene_wet_bestuursrecht`, `valid_from: 2026-01-01`, `bwb_id: BWBR0005537`, url naar de toestand van 1 januari 2026.
- `procedure` met één procedure, `beschikking` (standaard, `legal_character: BESCHIKKING`), in de stappen AANVRAAG, BEHANDELING, BESLUIT, BEKENDMAKING en BEZWAAR.
- 43 artikelen uit de hoofdstukken 2, 3, 4, 6, 7 en 10. Daarvan hebben 40 `machine_readable`; 6:4, 7:3 en 7:12 hebben alleen tekst. Het bestand heeft 31 haken (`hooks`): 19 op de stap BESLUIT of BEKENDMAKING van een beschikking, 6 op het indienen van een aanvraag en 6 op het indienen van een bezwaarschrift.
- Het bestand bevat commentaarregels uit de chronolexografie-PoC, met verwijzingen naar "deze poc" en naar eerdere aanpassingen.

**Wat verandert ten opzichte van de geoogste versie 2026-01-01.**

| | Geoogste versie | Nieuwe versie |
|---|---|---|
| Schema | v0.5.2 | v0.8.22 |
| Artikelen | 565, opgedeeld in 1745 leden en onderdelen | 43, per artikel |
| `machine_readable` | geen | 40 artikelen |
| `procedure` | geen | beschikking |
| Aanhef (`preamble`) | aanwezig | ontbreekt |
| `publication_date` | 2026-01-22 | 2026-01-01 |

Wat bij vervanging verdwijnt:

- de wettekst van de 522 artikelen die niet in de 43 zitten;
- de aanhef;
- artikel 6:8, leden 2 tot en met 4 (de nieuwe versie heeft alleen lid 1);
- de verwijzingen naar andere artikelen als link in de tekst.

De tekst van de 43 artikelen komt verder overeen met de geoogste versies. Artikel 2:10 vermeldt lid 2 als "nog niet in werking getreden"; de oogst laat dat lid weg. Bij 4:5 en 6:6 mist de geoogste versie 2026-01-01 de slotzin van het eerste lid; de nieuwe versie en de latere oogsten hebben die wel.

**Controle.**

- Het bestand valideert tegen schema v0.8.22 (`schema/v0.8.22/schema.json` in regelrecht), en ook tegen v0.8.24 en v0.8.26. Gecontroleerd met een JSON-schemavalidator (draft-07), met YAML ingelezen als YAML 1.2. De validator van de engine (`just validate`) is niet gedraaid.
- `procedure` is in v0.8.22 een gedefinieerde eigenschap (RFC-008).
- `$id` is gelijk aan de mapnaam, de bestandsnaam aan `valid_from`, en `$schema` volgt de vorm van de andere regelingen op de branch (`refs/tags/schema-vX.Y.Z`). De nieuwste geoogste versies op de branch gebruiken v0.8.24.

**Schaduw door latere versies.**

De engine kiest per rekendatum de versie met de laatste `valid_from` die op of vóór die datum ligt, ook als die versie geen logica heeft. De procedure en de haken worden gelezen uit de versie die op de rekendatum geldt. Zonder rekendatum kiest de engine de nieuwste versie.

| Rekendatum | Versie die geldt | Logica en procedure |
|---|---|---|
| 2026-01-01 tot en met 2026-06-03 | 2026-01-01 (deze versie) | ja |
| 2026-06-04 tot en met 2026-06-30 | 2026-06-04 | nee |
| 2026-07-01 tot en met 2026-07-31 | 2026-07-01 | nee |
| 2026-08-01 tot en met 2026-08-14 | 2026-08-01 | nee |
| vanaf 2026-08-15, en zonder rekendatum | 2026-08-15 | nee |

Een berekening met een rekendatum in december 2026 krijgt de Awb zonder procedure.

## Impact

- Corpus: één bestand in dit traject gewijzigd. Andere versies van de Awb en andere regelingen blijven ongewijzigd.
- KVK-regelwerken: op de branch hebben alleen Handelsregisterwet 2007, versie 2025-07-16 (artikel 11), en Handelsregisterbesluit 2008, versie 2024-10-01 (artikel 3), `machine_readable`. Geen van beide heeft een `legal_character` of een `source.regulation: algemene_wet_bestuursrecht`. De Awb raakt de KVK-regelwerken pas als Hrb 4 en 5 als beschikking worden gemodelleerd.
- Scenario's: op de branch staat één scenariobestand (`wet_op_de_zorgtoeslag/scenarios/eligibility.feature`). Het raakt de Awb niet. Er zijn nog geen KVK-scenario's.
- Editor: de nieuwe versie is alleen zichtbaar en werkzaam op rekendata van 2026-01-01 tot en met 2026-06-03.

## Alternatieven

Voor de schaduw door latere versies zijn er vier opties. Er is nog geen keuze gemaakt.

1. **De KVK-scenario's rekenen op een datum tussen 2026-01-01 en 2026-06-03.** Geen wijziging in het corpus. De scenario's rekenen dan niet op de actuele datum, en een berekening zonder rekendatum krijgt de Awb zonder procedure.
2. **De logica en de procedure ook in de latere versies opnemen** (2026-06-04, 2026-07-01, 2026-08-01, 2026-08-15, of alleen de laatste). De tekst van de 43 artikelen is in die vier versies gelijk aan die in deze versie, op link-opmaak, 2:10 lid 2 en 6:8 leden 2 tot en met 4 na. Vier bestanden met dezelfde logica moeten daarna samen worden bijgehouden.
3. **Deze versie plaatsen onder de laatste `valid_from` (2026-08-15).** Eén bestand met logica dat op de actuele datum geldt. Bestandsnaam, `valid_from` en url wijken dan af van de toestand van de wet waaruit de variant komt.
4. **De latere geoogste versies in dit traject weghalen.** Deze versie geldt dan vanaf 2026-01-01 zonder einddatum. Een nieuwe oogst kan de versies terugzetten, en de wettekst van de latere toestanden is in het traject niet meer te zien.

## Open punten voor het team

- Welke optie voor de schaduw door latere versies?
- Blijft schema v0.8.22, of gaat het bestand naar v0.8.24 zoals de nieuwste oogsten? Het bestand valideert tegen beide.
- Moeten de wettekst van de 522 andere artikelen, de aanhef en 6:8 leden 2 tot en met 4 terugkomen, bijvoorbeeld door de artikelen met logica in de geoogste versie in te voegen in plaats van het bestand te vervangen?
- Blijven de commentaarregels uit de chronolexografie-PoC in het bestand staan? Eén regel verwijst naar een review van een PR buiten deze repository.
- Hrb 4 en 5 hebben nog geen logica. Pas als de inschrijving en de weigering als beschikking zijn gemodelleerd, is te toetsen of de Awb-haken werken.
