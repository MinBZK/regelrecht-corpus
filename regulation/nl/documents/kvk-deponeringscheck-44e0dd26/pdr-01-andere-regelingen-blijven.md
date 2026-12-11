# PDR 01: De andere regelingen op de trajectbranch blijven staan

Datum: 2026-12-10

## Status

Voorgesteld

## Besluit

Dit traject haalt geen regelingen van de branch. De regelingen die met development zijn meegekomen, blijven staan; het traject brengt de casus zelf in orde.

## Achtergrond

Team, 10 december 2026: PDR 02 van het kandidaten-traject (`traject/kvk-kandidaten-a88b8416`, status Voorgesteld) overnemen voor dit traject. Dat besluit is daar genomen omdat op de branch veel staat dat de casus niet nodig heeft, en de vraag was of dat de scenario's in de weg staat. Dezelfde vraag speelt hier.

De branch `traject/kvk-deponeringscheck-44e0dd26` is development (`ab5e5a5036e`) met negen eigen commits (stand `00478fbf463`). Daarmee staat de hele geoogste corpus erop: 4158 regelingen in 18.514 versies. Eén bestand heeft regelwerk: BW Boek 2 versie 2026-07-01, met modellen voor art. 394, 395a en 398.

## Overweging

- De editor laadt per wet. Voor deze casus zijn dat BW Boek 2 (84 versies) en de regelingen waaruit de modellen lezen: de Handelsregisterwet 2007 (33 versies) en de Wet op het financieel toezicht (124 versies). De overige regelingen worden niet geladen.
- Geen geoogste versie schaduwt de casus. De modellen staan op de jongste versie van BW Boek 2 (2026-07-01).
- Bij een sync met development zet de harvester weggehaalde regelingen terug.
- Wat de scenario's nu tegenhoudt, zit in de casus zelf en in de engine. De andere regelingen op de branch spelen daarin geen rol.

## Details

Wat in de casus zelf aandacht vraagt:

- **Grootte van het bestand.** De engine weigert een wetsbestand boven 1.000.000 bytes; BW Boek 2 versie 2026-07-01 is 1.257.144 bytes. Op 10 december 2026 gemeld bij regelrecht.
- **Typecontrole.** Vijf uitkomsten in de modellen van art. 394 en 398 kunnen leeg blijven zonder dat het model dat aangeeft. De engine weigert de wet daarop bij het laden (`04-analyse-toets-aan-de-wettekst`, modelfout 3).
- **`untranslatables` met `accepted: false`.** Alle drie de modellen hebben ze: de engine weigert in de standaardmodus het hele artikel (modelfout 7).
- **Uitkomsten die niet bestaan.** De modellen lezen uit de Handelsregisterwet 2007 en de Wet op het financieel toezicht, die geen model hebben, en uit drie Europese richtlijnen die niet in de corpus staan (modelfout 4).
- **Koppelingen tussen de artikelen.** De modellen van art. 394, 395a en 398 lezen elkaars uitkomsten niet (modelfout 1).
- **Rekendatum.** Nog niet gekozen. De versie met de modellen geldt vanaf 2026-07-01; een scenario op een eerdere datum valt op een versie zonder regelwerk.
- **Scenario's.** Bij BW Boek 2 staan 85 scenario's (`05-testbaan-scenarios-en-mutatietest`). Ze draaien lokaal op een ingekorte kopie van de wet, buiten de branch.

Gecontroleerd op `origin/traject/kvk-deponeringscheck-44e0dd26`, 10 december 2026.

## Impact

- Datamodel: geen wijziging in de regelingen van de branch.
- Ontwikkelteam: de punten onder Details worden in de casus of bij regelrecht opgelost.
- Tijdlijn: een sync met development geeft geen conflict over weggehaalde regelingen.

**Open punten**

- Welke rekendatum gebruiken de scenario's?
- Het besluit van 5 maart 2024 (Stb. 2024, 52) staat niet in de corpus en heeft in de wettenbank geen eigen nummer, voor zover na te gaan. Hoe de bedragen voor micro en de boekjaarregel in de corpus komen, is nog niet gekozen (`02-pakket-afbakening`, bevinding 1).
- Komt de ontheffing van art. 2:394 lid 5 binnen de afbakening, dan is een eigen besluit nodig over de versie van de Awb (`02-pakket-afbakening`, bevinding 6).

## Alternatieven

1. **Alle regelingen weghalen die de casus niet gebruikt.** Een sync met development of een nieuwe oogst zet ze terug, en de editor vraagt een harvest aan voor wat ontbreekt. Niet gekozen.
2. **Een minicorpus op de branch maken met alleen de regelingen van de casus.** Dat is een tweede bron naast het traject, die apart bijgehouden moet worden. Niet gekozen. De ingekorte kopie van BW Boek 2 waarmee de scenario's nu lokaal draaien, is een tijdelijk hulpmiddel buiten de branch tot de engine het bestand laadt.
3. **BW Boek 2 op de branch inkorten tot de drie artikelen.** De wet op de branch is dan niet meer de geoogste wet, en een nieuwe oogst zet de artikelen terug. Niet gekozen.
4. **Eerdere geoogste versies van BW Boek 2 weghalen.** Er is geen latere versie die schaduwt; eerdere versies raken de scenario's niet zolang de rekendatum op of na 2026-07-01 ligt. Niet gekozen.
