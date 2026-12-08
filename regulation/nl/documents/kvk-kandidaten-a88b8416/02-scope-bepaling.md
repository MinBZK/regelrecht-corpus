# Scope-bepaling (08-12-2026)

Voorstel voor de afbakening van dit traject: welke artikelen meedoen, wat de rand is en wat buiten valt. De besluiten liggen bij het team en de jurist; dit document legt ze voor.

## Werkwijze

De afbakening begint bij scenario's uit de toelichting bij de wet. Een situatie die de wetgever beschrijft, laat zien welke artikelen een casus raakt, ook buiten de regelvoorstellen. Daarna volgt de checklist uit het voorstel voor de afbakening (`frontend-poc-regelwerken/src/verkenning/afbakening.md` in regelrecht, branch `feat/validatie-afbakening`) als controle.

1. Bronnen gezocht via SRU op `repository.overheid.nl`, dossier 30 656 en Staatsblad 2008.
2. Per passage een situatie uitgeschreven, met vindplaats en citaat. Elk citaat is woordelijk tegen de bron gecontroleerd.
3. Elke situatie getoetst aan de tekst zoals die nu geldt (Handelsregisterwet 2007 versie 2025-07-16, Handelsregisterbesluit 2008 versie 2024-10-01).
4. Per situatie de geraakte artikelen bepaald uit de wettekst. Een controle via het spoor van de engine volgt als de scenario's draaien.
5. Voor artikelen op de rand beschreven wat binnenhalen of buiten laten betekent (Hrw 18).
6. De modellen op de branch nagelopen (stand: commit `178edca808e`, 8 december 2026).

## Bronnen

- Memorie van toelichting Handelsregisterwet 200. (Kamerstukken II 2005/06, 30 656, nr. 3), bij de artikelen 9 tot en met 15.
- Nota van toelichting Handelsregisterbesluit 2008 (Stb. 2008, 240), bij de artikelen 3, 4 en 5.
- Nota naar aanleiding van het verslag (Kamerstukken II 2006/07, 30 656, nr. 6).
- Amendement nr. 14 (Kamerstukken II 2006/07, 30 656), dat artikel 39 onder f in de wet bracht: "de criteria om een inschrijving te weigeren".
- Ter vergelijking: Stb. 2024, 210 (wijziging Handelsregisterbesluit 2008).

## Scenario's

Bij elk scenario staat de situatie, de herkomst met citaat, en welke artikelen het raakt. Artikelen uit de regelvoorstellen staan vet.

### Scenario 1: eerste vestiging

- **Situatie.** Een onderneming geeft op het formulier een eerste vestiging op; de opgave is van een bevoegd persoon en juist. De Kamer schrijft in en kent een vestigingsnummer toe.
- **Herkomst.** MvT: "Een onderneming zal altijd ten minste één vestiging hebben." en "Aan elke vestiging wordt een nummer toegekend." NvT art. 4: "Indien de kamer geen reden heeft om te twijfelen aan de bevoegdheid van de persoon en de juistheid van de inschrijving, wordt overgegaan tot inschrijving."
- **Raakt.** **Hrw 11 lid 1**, **Hrb 3 lid 1**, **Hrb 4 lid 1 en 3**, **Hrb 35**; Hrw 18, Hrw 19 lid 1; Awb.

### Scenario 2: verhuisbericht als opgave

- **Situatie.** De Kamer ontvangt een verhuisbericht en aanvaardt dat als opgave van het nieuwe adres.
- **Herkomst.** NvT art. 3: "Een voorbeeld hiervan is een ontvangen verhuisbericht van een onderneming." en "dit is een discretionaire bevoegdheid van de kamer en de opgave dient uiteraard wel volledig en ondertekend te zijn door een opgaveplichtige."
- **Raakt.** **Hrb 3 lid 2**, **Hrw 11 lid 1 onder c**; Hrw 18.

### Scenario 3: hoofdvestiging

- **Situatie.** Een onderneming met een tweede vestiging wijst een hoofdvestiging aan.
- **Herkomst.** MvT: "Indien er meerdere vestigingen zijn, wordt van de onderneming gevraagd één hoofdvestiging te kiezen."
- **Raakt.** **Hrw 11 lid 2**.

### Scenario 4: vestiging van een stichting

- **Situatie.** Een stichting zonder onderneming geeft een vestiging op; opgenomen wordt de naam.
- **Herkomst.** MvT: "Artikel 12 geeft aan welke authentieke gegevens over rechtspersonen in het register ingeschreven moeten worden, en 14 welke gegevens over de vestiging van een rechtspersoon worden opgenomen."
- **Raakt.** **Hrw 14**; Hrw 6, Hrw 18 lid 1.

### Scenario 5: opgave door iemand die niet bevoegd is

- **Situatie.** De opgave komt van iemand die niet bevoegd is. De Kamer weigert.
- **Herkomst.** NvT art. 5: "De kamer moet in een dergelijk geval de inschrijving weigeren."
- **Raakt.** **Hrb 4 lid 1**, **Hrb 5 lid 1**; Hrw 18; Awb.

### Scenario 6: strijd met een ander basisregister

- **Situatie.** Een gegeven in de opgave wijkt af van een ander basisregister. De Kamer kan weigeren; het andere register is leidend.
- **Herkomst.** NvT art. 5: "Wanneer een gegeven, bijvoorbeeld een op een bepaalde manier gespelde persoonsnaam, daarvan afwijkt, is de wijze waarop het gegeven in de gemeentelijke basisadministratie staat leidend."
- **Raakt.** **Hrb 5 lid 2 onder d**; Wet BRP. Voor een vestigingsadres mogelijk de Wet BAG; daar geeft de NvT geen voorbeeld van.

### Scenario 7: onvolledige opgave

- **Situatie.** De opgave is onvolledig of de handtekening ontbreekt. De Kamer stelt in de gelegenheid aan te vullen, of weigert.
- **Herkomst.** NvT art. 5: "bijvoorbeeld de handtekening ontbreekt" (onder a) en "indien de oprichtingsovereenkomst van een vennootschap andere vennoten noemt dan degenen die opgegeven zijn op het formulier" (onder b).
- **Raakt.** **Hrb 5 lid 2 onder a en b**, **Hrb 5 lid 3**.

### Scenario 8: strijd met wat al is ingeschreven

- **Situatie.** Een opgave tot wijziging botst met wat al is ingeschreven, bijvoorbeeld een datum van beëindiging vóór de datum van ingebruikname.
- **Herkomst.** NvT art. 5 onder c: "een opgave wordt ingediend betreffende de uittreding van een bestuurder met een ingangsdatum die blijkens de bestaande inschrijving ligt vóór de datum van diens benoeming." De variant voor een vestiging is eigen.
- **Raakt.** **Hrb 5 lid 2 onder c**, **Hrw 11 lid 1 onder d**.

### Scenario 9: twijfel en geen bewijsstukken

- **Situatie.** De Kamer twijfelt aan de juistheid, vraagt bewijsstukken, en krijgt die niet.
- **Herkomst.** NvT art. 4: "Voor dit onderzoek kan de kamer vragen om nadere bewijsstukken." NvT art. 5: "Indien dit bewijs achterwege blijft of niet overtuigend is, kan dit onderdeel worden ingeroepen."
- **Raakt.** **Hrb 4 lid 2**, **Hrb 5 lid 2 onder e**.

### Scenario 10: bezwaar tegen een weigering

- **Situatie.** Tegen een weigering wordt bezwaar gemaakt.
- **Herkomst.** NvT art. 5: "Een dergelijke weigering is een besluit in de zin van de Algemene wet bestuursrecht, waartegen bezwaar en beroep openstaan."
- **Raakt.** **Hrb 5**; Awb.

## Wie beslist

Wie een punt beslist, volgt uit het soort vraag.

- **De jurist** beslist over wat de wet zegt: welke lezing geldt, of iets een besluit is, waar de grondslag ligt, of iets een open norm of oordeelsruimte is. Feedback van de jurist is bindend.
- **Het team** beslist over hoe het traject werkt: wat wordt gemodelleerd en wat een aangeleverd feit blijft, wat naar `03-data-koppelingen` gaat, de volgorde en de peildatum.
- **De Kamer** stelt als bestuursorgaan vast: zij aanvaardt de afbakening of stuurt haar terug.

Een punt dat beide raakt, wordt gesplitst. Bij Hrw 18 koos het team voor een aangeleverd feit; de rechtsvragen eronder liggen bij de jurist.

Open: wie is in dit traject de jurist?

## Voorstel voor de afbakening

Per regeling het voorstel, de reden en wie beslist. Onder "In de corpus" staat wat de trajectbranch bevat: de versie die geldt op rekendatum 1 maart 2026, en of het artikel alleen tekst heeft of ook een model (stand 8 december 2026, commit 9db60484eac).

### In

- **Hrw 11 en 14; Hrb 3, 4, 5 en 35.** Regelvoorstellen; elk geraakt door ten minste één scenario. Beslist: team.
  - In de corpus: Hrw versie 2025-07-16 (33 versies, 2008-07-01 tot en met 2025-07-16), art. 11 en 14 met model; dit is de enige versie met een model. Hrb versie 2024-10-01 (de enige versie), art. 3, 4, 5 en 35 met model, schema v0.5.2.
- **Hrw 18 (wie verplicht of bevoegd is tot opgave), als aangeleverd feit.** Hrb 4 lid 1 en Hrb 5 lid 1 vragen of de opgave van een bevoegd persoon komt. Of iemand bevoegd is, beoordeelt de Kamer; het model leest dat oordeel als feit met een vindplaats in Hrw 18. De impact van de keuzes staat onder "Wat het betekent als Hrw 18 binnenkomt". Besloten door het team op 8 december 2026; de rechtsvragen liggen bij de jurist.
  - In de corpus: Hrw 18 alleen tekst (versie 2025-07-16). Hrb 6, waar lid 6 naar verwijst, ook alleen tekst. Er hoeft geen model bij: het feit wordt aangeleverd.
- **Hrw 39 onder f, als grondslag.** Grondslag van de weigeringsgronden in Hrb 5 lid 2. Hoort in de `legal_basis` van Hrb 5; geen eigen logica. Beslist: jurist.
  - In de corpus: Hrw 39 alleen tekst (versie 2025-07-16). Het model van Hrb 5 noemt het artikel in de uitleg bij lid 2.
- **Awb (beschikking, bezwaar), via de procedure.** Inschrijving en weigering zijn besluiten (scenario 1, 5 en 10). De Awb staat op de branch volgens PDR 03, die PDR 01 vervangt. Beslist: team (PDR 03).
  - In de corpus: Awb versie 2026-01-01 uit de regelrecht-corpus (PDR 03), 565 artikelen, waarvan 23 met model, onder meer 3:41, 3:46, 4:13, 6:7 en hoofdstuk 8 (beroep); procedures beschikking en beroep. Art. 1:3 (begrip besluit) en 2:1 (gemachtigde) hebben alleen tekst. De 177 andere Awb-versies hebben geen model; de versie van 2026-06-04 en later schaduwen deze.
- **Hrw 19 lid 1 en 3 en de Dienstenwet, als aangeleverd feit.** Hrb 3 lid 3 noemt beide. Of de Kamer op grond daarvan al zorgt voor elektronische uitwisseling, leest het model als feit met een vindplaats in de Dienstenwet en Hrw 19. Besloten door het team op 8 december 2026.
  - In de corpus: Hrw 19 alleen tekst (versie 2025-07-16). Dienstenwet 13 versies, op 1 maart 2026 versie 2026-01-01, geen model.

### Nader bekijken

- **Hrw 6 (welke rechtspersonen worden ingeschreven).** Scenario 4 veronderstelt een ingeschreven rechtspersoon. Mogelijk volstaat een aangeleverd feit. Beslist: jurist.
  - In de corpus: Hrw 6 alleen tekst (versie 2025-07-16).
- **Kosteloze bevestiging van de inschrijving.** De NvT bij art. 3 noemt de bevestiging; de tekst van art. 3 noemt haar niet, in 2008 en nu. Grondslag nog niet gevonden. Beslist: jurist.
  - In de corpus: Awb 3:41 (bekendmaking) met model, in de Awb van PDR 03. Het Financieel besluit handelsregister 2008 zit niet in de corpus.

### Naar `03-data-koppelingen`

- **Wet BRP, Wet BAG.** Hrb 5 lid 2 onder d vergelijkt met een ander basisregister. Het oordeel blijft bij de Kamer; de gegevens zijn een koppeling. Beslist: team.
  - In de corpus: Wet BRP 18 versies, op 1 maart 2026 versie 2025-11-11, geen model. Wet BAG 7 versies, op 1 maart 2026 versie 2025-02-12, geen model. Een koppeling heeft geen model nodig; het oordeel van de Kamer is een aangeleverd feit in Hrb 5.

### Uit

- **Hrb 51 lid 3 en 4 (afscherming tegen inzage).** Gaat over inzage. Deze casus gaat over de opname van gegevens. Beslist: team.
  - In de corpus: Hrb 51 alleen tekst (versie 2024-10-01); lid 4 is leeg in die versie.

## Bevindingen

Elk punt heeft een gewicht zoals in de testbaan: een *fout* houdt de keuring tegen, een *gat* wordt gedicht of met een reden vastgelegd, een *rechtsvraag* gaat open mee.

### Fout

- Hrb 3 leest `elektronische_uitwisseling_gewaarborgd` uit de Dienstenwet en uit Hrw 2007. Geen van beide levert die uitkomst. Verwerkt op 8 december 2026: beide zijn aangeleverde feiten met de Dienstenwet en Hrw 19 als vindplaats. Het team besloot op 8 december 2026 dat dit zo blijft (zie "In").
- Hrb 3 heeft twee `untranslatables` met `accepted: false`, Hrb 4 één ("onverwijld"). De engine weigert die artikelen zolang ze niet zijn aanvaard of opgelost. Verwerkt op 8 december 2026: alle drie staan op `accepted: true`, net als de untranslatable "indien nodig" in het nieuwe model van Hrb 5. Aanvaard door het team op 8 december 2026. Het gat blijft in het model zichtbaar; de engine voert de artikelen nu uit. Of "onverwijld" een open norm is, blijft een vraag voor de jurist.
- Hrb 35 (verrijking van 12:08) heeft een untranslatable met `accepted: false`: "het opnemen van de gegevens in het handelsregister over een vestiging". De engine weigerde het artikel, ook in de standaardmodus. Verwerkt op 8 december 2026: de untranslatable staat op `accepted: true`. Hrw 11 en 14 schrijven ook een opname in het register voor; de beperking van het formaat is dezelfde. De engine voert Hrb 35 nu uit, ook in de strenge modus. Aanvaard door het team op 8 december 2026.

### Gat

- Hrb 4 en 5 hadden geen `produces.legal_character`. Verwerkt op 8 december 2026: beide zijn `BESCHIKKING`, Hrb 5 met `decision_type: AFWIJZING`.
- Hrb 5 en Hrb 35 hadden geen model. Verwerkt op 8 december 2026; zie "Verwerkt in de regelwerken".
- Rekendatum: de Handelsregisterwet heeft logica vanaf 2025-07-16, de Awb met procedure geldt van 2026-01-01 tot en met 2026-06-03 (PDR 03). Scenario's die beide nodig hebben, kunnen nu alleen in dat venster rekenen. Besloten door het team op 8 december 2026: de scenario's rekenen op 1 maart 2026, tot het team een keuze maakt over de latere Awb-versies (open punt in PDR 03).
- De editor voert per scenario één uitkomst uit (regelrecht #2182). Scenario's met meer uitkomsten worden rood. Dit traject lost dat niet op. Aanvaard door het team op 8 december 2026: het traject wacht tot regelrecht #2182 wordt opgepakt.

- De Awb van PDR 01 kent geen beroep bij de bestuursrechter (hoofdstuk 8) en ook 6:21, 6:23, 7:1 en 7:12 niet. De NvT bij art. 5 noemt bezwaar én beroep. Bezwaar werkt (scenario 10); beroep kan in dit traject niet worden doorgerekend. Getest op 8 december 2026: de scenario's van de chronolexografie-PoC, die de Awb uit de regelrecht-corpus gebruiken, slagen daarmee 83 van de 83; met de Awb van PDR 01 47 van de 83. De andere 36 lopen vast op die ontbrekende artikelen en op andere namen voor dezelfde uitkomst (6:7 `bezwaartermijn_weken` tegenover `termijn_weken`, 6:9 `bezwaarschrift_tijdig_ingediend` tegenover `bezwaar_of_beroepschrift_tijdig_ingediend`). Verwerkt op 8 december 2026: het team koos de Awb uit de regelrecht-corpus (PDR 03), met hoofdstuk 8 en de procedure beroep. De 13 scenario's van dit traject slagen ook daarmee; scenario 10 toetst nu `termijn_weken`.

### Rechtsvraag

- Oordeelsruimte: Hrb 3 lid 2 en Hrb 5 lid 2 zijn kan-bepalingen; "ervan overtuigd" in Hrb 4 lid 3 en Hrb 5 lid 1 is een oordeel van de Kamer. Die blijven aangeleverde feiten.

## Verwerkt in de regelwerken (8 december 2026)

- **Hrb 3.** De twee bronnen die niet bestonden, zijn aangeleverde feiten met de Dienstenwet en Hrw 19 als vindplaats. De twee untranslatables staan op `accepted: true`.
- **Hrb 4.** `produces.legal_character: BESCHIKKING`: de inschrijving is een besluit. Het aangeleverde oordeel "de Kamer is ervan overtuigd dat de opgave door een bevoegde is gedaan" heeft Hrw 18 als vindplaats, volgens het besluit van het team over Hrw 18. De untranslatable "onverwijld" staat op `accepted: true`.
- **Hrb 5.** Gemodelleerd via de verrijking in de editor (8 december 2026, 12:01). Aangevuld: `produces.legal_character: BESCHIKKING` met `decision_type: AFWIJZING`; Hrw 18 als vindplaats bij de bevoegdheid in lid 1; Hrw 39 onder f als grondslag in de uitleg bij lid 2. De untranslatable "indien nodig" (lid 3) staat op `accepted: true`.
- **Hrb 35.** Gemodelleerd via de verrijking in de editor (8 december 2026, 12:08): elk gegeven (telefoonnummer, e-mailadres, internetadres, korte aanduiding van de activiteit) is een eigen uitkomst. De untranslatable over het opnemen in het register staat op `accepted: true`; zie "Fout".
- **Gecontroleerd:** het bestand is geldig tegen schema v0.5.2, dat het bestand zelf noemt. Elke variabele in de acties is gedeclareerd. Elk citaat in de toegevoegde uitleg staat woordelijk in de wettekst. Engine 0.3.0 (regelrecht main 9a4d7c79c), rekendatum 1 maart 2026: Hrb 3, 4 en 5 en Hrw 11 en 14 geven in acht situaties uit de scenario's de uitkomst die uit de wettekst volgt. Hrb 35 neemt de vier opgegeven gegevens over, in de standaardmodus en in de strenge modus. Niet gedraaid: `just validate`.
- **Scenario's als Gherkin.** `handelsregisterbesluit_2008/scenarios/opgave-en-inschrijving.feature` (scenario 1, 2, 5 tot en met 10) en `handelsregisterwet_2007/scenarios/gegevens-vestiging.feature` (scenario 1, 3 en 4, plus een eigen scenario uit de wettekst van Hrw 14 lid 1). Elk scenario noemt zijn herkomst. Gedraaid met de BDD-runner van de engine (regelrecht main 9a4d7c79c), op een minicorpus met Hrw 2025-07-16, Hrb 2024-10-01 en de Awb van PDR 03: 13 van de 13 groen (eerder ook met de Awb van PDR 01). Scenario 10 toont dat de Awb aanhaakt bij de weigering: motivering vereist (3:46) en een bezwaartermijn van zes weken (6:7).
- **Niet verwerkt:** de grondslag van het hele besluit (de aanhef) als `legal_basis` bovenaan het regelwerk. De aanhef noemt nog "18, achtste lid"; dat vraagt eerst de jurist.
- **Let op:** Hrb 51 lid 4 is leeg in de geoogste versie 2024-10-01.

## Wat afvalt of een nieuwe bron nodig heeft

- De MvT zegt dat een onderneming wordt ingeschreven "bij de kamer waar zij haar hoofdvestiging heeft". De wet kent nu één Kamer (Hrw art. 1); dat deel van scenario 3 valt af.
- Hrb 3 lid 3 en 4, Hrb 4 lid 1 (uitzondering voor onderzoek in een andere lidstaat) en Hrb 5 lid 3 luiden nu anders dan in 2008. De toelichting bij die wijzigingen is nog niet gezocht.

## Open punten

- Akkoord van het team en de jurist op het voorstel voor de afbakening hierboven.
- De keuze over de latere Awb-versies (open punt in PDR 03). Tot dan rekenen de scenario's op 1 maart 2026 (besluit van het team, 8 december 2026).
- Staan er scenario's in de editor die nog niet in git zijn vastgelegd?
- Scenario 1 tot en met 10 staan sinds 8 december 2026 als Gherkin naast de wet; zie "Verwerkt in de regelwerken".

# Bijlagen 1

> ## Wat het betekent als Hrw 18 binnenkomt

> Hrb 4 lid 1 en Hrb 5 lid 1 vragen of de opgave afkomstig is van een bevoegd persoon. Hrw 18 zegt wie verplicht is tot opgave. Voor elk artikel op de rand van de afbakening beschrijft dit document wat er meekomt als het binnenkomt, en wat ontbreekt als het buiten blijft. Hrw 18 is het eerste.

> ### Wat Hrw 18 regelt

> - Lid 1: degene aan wie de onderneming toebehoort, of ieder der bestuurders van een rechtspersoon uit Hrw 6.
> - Lid 2: degene die belast is met de dagelijkse leiding.
> - Lid 3 en 4: als niemand in Nederland is gevestigd, de leiding in Nederland, de leiding van de hoofdnederzetting of een gevolmachtigde handelsagent.
> - Lid 5: een publiekrechtelijke rechtspersoon.
> - Lid 6: bij algemene maatregel van bestuur kunnen andere personen worden aangewezen die verplicht of bevoegd zijn tot opgave.

> ### Wat Hrw 18 leest

> - Hrw 5 en 6: welke ondernemingen en rechtspersonen worden ingeschreven.
> - Hrb 6, via lid 6: extra verplichten (bestuurder van een publiekrechtelijke rechtspersoon, beheerder in Nederland, bewindvoerder). Hrb 6 lid 2 voegt per soort gegeven anderen toe en verwijst daarbij naar BW Boek 1 art. 390, de Wft (1:107, 5:34) en de Faillissementswet. Hrb 41a lid 2 maakt de griffier verplicht bij een bestuursverbod.
> - Hrb 12: de gevolmachtigde handelsagent uit lid 4.
> - Drie open begrippen: "toebehoort", "gevestigd" en "dagelijkse leiding". De MvT: "Wie belast is met de dagelijkse leiding van een rechtspersoon zal van geval tot geval moeten worden bepaald."

> ### Wat op Hrw 18 inwerkt

> - Hrw 19 lid 1: "De daartoe verplichte personen doen" de opgaven die de Kamer nodig heeft.
> - Hrw 20: termijnen. De eerste opgave van een onderneming valt in een periode van een week vóór tot een week na de start; andere opgaven uiterlijk een week na het feit.
> - Hrw 47: het verbod om niet aan de opgaveplicht te voldoen. De Wet op de economische delicten noemt Hrw 27 en 47. Hrw 47a en 47b gaan alleen over de UBO-opgave.
> - Hrb 4 lid 1 en Hrb 5 lid 1: de bevoegdheid.
> - Hrb 50: gegevens die zijn opgenomen zonder opgave door een daartoe bevoegd persoon.
> - Hrw 22a lid 6: inzage door degene die tot opgave verplicht is.

> ### Versies

> - 2008: acht leden. Lid 6 en 7 regelden bij welke Kamer werd ingeschreven.
> - Vanaf 2014-01-01: zes leden. Er is één Kamer; het oude lid 8 is lid 6.
> - 2025-07-16: de inhoud lijkt gelijk aan 2014; de opmaak verschilt. Een klein verschil in de woordtelling is nog niet uitgezocht.
> - Verouderde verwijzingen: de aanhef van het Hrb noemt nog "18, achtste lid". BW Boek 2 art. 77 en 188 verwezen in de versie van 2013 naar het vervallen lid 6 en 7.

> ### Keuze 1: uit

> Hrb 4 lid 1 en Hrb 5 lid 1 hebben dan geen vindplaats voor de bevoegdheid. Scenario 5 kan draaien. De testbaan toont de bevoegdheid dan als onbeantwoorde vraag.

> ### Keuze 2: in als aangeleverd feit

> Het model leest "de opgave is afkomstig van een bevoegd persoon" als oordeel van de Kamer, met Hrw 18 als vindplaats. Er komen geen regelingen bij. Dit is de keuze van het team (8 december 2026).

> ### Keuze 3: in als model

> Hrw 18 wordt een afleiding van rechtsvorm, rol en vestigingsland naar "verplicht tot opgave". Dan komen Hrw 5 en 6, Hrb 6 en Hrb 12 binnen, en via Hrb 6 lid 2 nog meer verwijzingen. Er ontstaan drie rechtsvragen:

> - **Verplicht of bevoegd.** Hrw 18 lid 1 tot en met 5 zegt "verplicht"; Hrb 4 en 5 vragen "bevoegd". De wettekst zegt niet dat elke verplichte ook bevoegd is. De NvT bij Hrb 6 spreekt van functionarissen "die bevoegd zijn tot het doen van opgave".
> - **Een gemachtigde.** De MvT noemt aanlevering "door een ander dan degene die tot inschrijving verplicht is", met scholen waarvan OCW de gegevens aanlevert als voorbeeld. Een notaris of intermediair loopt via Awb 2:1. Dat artikel heeft in de Awb van dit traject alleen tekst (PDR 03).
> - **Dagelijkse leiding** blijft een open norm, die van geval tot geval wordt bepaald.

> Nieuwe scenario's bij deze keuze:

> - De voorzitter van een stichting zonder bestuurders in Nederland doet de opgave (lid 2; de MvT noemt "de voorzitter van een stichting").
> - OCW levert de gegevens van een school aan; de school controleert ze (MvT).
> - Een buitenlandse onderneming geeft op via een gevolmachtigde handelsagent (lid 4).
>   - Een vestiging wordt later dan een week opgegeven (Hrw 20). Dit hoort bij handhaving.

> ### Besluit

> Team, 8 december 2026: Hrw 18 komt voor nu binnen als aangeleverd feit (keuze 2). De drie rechtsvragen bij keuze 3 gaan naar de jurist. Handhaving (Hrw 20 en 47, Wet op de economische delicten) blijft buiten de afbakening.


