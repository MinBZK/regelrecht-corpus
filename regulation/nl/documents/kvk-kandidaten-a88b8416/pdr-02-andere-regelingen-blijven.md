# PDR 02: De andere regelingen op de trajectbranch blijven staan

Datum: 2026-12-08

## Status

Voorgesteld

## Besluit

Dit traject haalt geen regelingen van de branch. De regelingen die met development zijn meegekomen, blijven staan; het traject brengt de casus zelf in orde.

## Achtergrond

Team, 8 december 2026: zorgen dat de andere regelingen op deze branch de huidige scenario's niet in de weg staan. Op de branch staat veel dat deze casus niet nodig heeft.

De branch `traject/kvk-kandidaten-a88b8416` is development (`d68608b7641`) met 28 eigen commits. Daarmee staat de hele geoogste corpus erop: 4158 regelingen in 18.513 versies. Drie bestanden hebben `machine_readable`: Handelsregisterwet 2007 versie 2025-07-16 (artikel 11), Handelsregisterbesluit 2008 versie 2024-10-01 (artikel 3) en Awb versie 2026-01-01 (PDR 01).

## Overweging

- De editor laadt per wet. Voor deze casus zijn dat Handelsregisterwet 2007 (33 versies), Handelsregisterbesluit 2008 (1 versie), Dienstenwet (13 versies) en de Awb. De overige regelingen worden niet geladen.
- Geen geoogste versie schaduwt de casus. Het model van de Handelsregisterwet staat op de nieuwste versie (2025-07-16); het Handelsregisterbesluit heeft één versie.
- De Dienstenwet is nodig: Handelsregisterbesluit 2008 artikel 3 leest eruit. Ontbreekt een regeling, dan vraagt de editor zelf een harvest aan.
- Bij een sync met development zet de harvester weggehaalde regelingen terug.
- De grens van 100 wetten en het bestand `status.yaml` spelen alleen bij de lokale BDD-runner op de volledige corpus.

## Details

Wat in de casus zelf aandacht vraagt:

| Punt | Waar | Gevolg |
|---|---|---|
| Peildatum | Handelsregisterwet 2007 | Een scenario vóór 2025-07-16 valt op een versie zonder logica. |
| `untranslatables` met `accepted: false` | Handelsregisterbesluit 2008 artikel 3 (twee) | De engine weigert het hele artikel. |
| Uitkomst die niet bestaat | Handelsregisterbesluit 2008 artikel 3 leest `elektronische_uitwisseling_gewaarborgd` uit de Dienstenwet en de Handelsregisterwet 2007 | Geen van beide regelingen levert die uitkomst. |
| Eén uitkomst per scenario | editor | Meer uitkomsten in één scenario worden in de editor rood. |
| Scenario's | branch | Er staan nog geen KVK-scenario's in git. Het enige scenariobestand gaat over de zorgtoeslag. |

Gecontroleerd op `origin/traject/kvk-kandidaten-a88b8416`, 8 december 2026.

## Impact

- Datamodel: geen wijziging in de regelingen van de branch.
- Ontwikkelteam: de punten onder Details worden in de casus opgelost.
- Tijdlijn: een sync met development geeft geen conflict over weggehaalde regelingen.

**Open punten**

- Staan er in de editor scenario's die nog niet in git zijn vastgelegd?
- Welke peildatum gebruiken de KVK-scenario's? Zie ook PDR 01 voor de Awb, die op een actuele datum geen procedure heeft.

## Alternatieven

1. **Alle regelingen weghalen die de casus niet gebruikt.** Een sync met development of een nieuwe oogst zet ze terug, en de editor vraagt een harvest aan voor wat ontbreekt. Niet gekozen.
2. **Een minicorpus maken met alleen de regelingen van de casus.** Dat is een tweede bron naast het traject, die apart bijgehouden moet worden. Niet gekozen.
3. **Latere geoogste versies van de casusregelingen weghalen.** Voor de Handelsregisterwet en het Handelsregisterbesluit is er geen latere versie die schaduwt. Voor de Awb staat de vraag in PDR 01. Niet gekozen.
