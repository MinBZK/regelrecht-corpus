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

Wie een punt beslist, volgt uit het soort vraag. Voor dit traject zijn dat de rollen hieronder. Wie elke rol vervult, is nog open.

- **Eindverantwoordelijke: de Kamer van Koophandel**, als bestuursorgaan dat inschrijft en weigert (Hrb 4 en 5), via mandaat. Aanvaardt de afbakening of stuurt haar terug, aanvaardt welke rechtsvragen open meegaan, en beslist als adviseurs het oneens zijn.
- **Beleidsmedewerker van het ministerie van EZK.** De minister van EZK is "Onze Minister" in de Handelsregisterwet (Hrw art. 1). Kent het doel van wet en besluit en ontvangt de signalen uit dit traject: de aanhef van het Hrb die nog "18, achtste lid" noemt, en de kosteloze bevestiging uit de NvT zonder grondslag in de tekst.
- **Beleidsmedewerker van de KVK.** Stelt voor hoe de Kamer de kan-bepalingen invult: Hrb 3 lid 2 (opgave op andere wijze, zoals een verhuisbericht), Hrb 5 lid 2 (weigeringsgronden) en "gerede twijfel" in onderdeel e. Een beleidsregel stelt de Kamer vast (Awb 4:81).
- **Jurist.** Beslist over wat de wet zegt: de rechtsvragen bij Hrw 18 (verplicht of bevoegd, de gemachtigde, dagelijkse leiding), de grondslag van Hrb 5 lid 2 in Hrw 39 onder f, en of inschrijving en weigering besluiten zijn. Dat advies is bindend.
- **Uitvoeringsdeskundige van de KVK.** Iemand die opgaven behandelt. Toetst de tien scenario's: komen ze voor, welke feiten legt de Kamer vast, hoe gaat de Kamer nu om met een verhuisbericht of een afwijking van een ander basisregister.
- **Team.** Beslist over hoe het traject werkt: wat wordt gemodelleerd en wat een aangeleverd feit blijft (Hrw 18: aangeleverd feit, 8 december 2026), wat naar `03-data-koppelingen` gaat, de volgorde en de peildatum.
- **Privacyfunctionaris.** Adviseert over koppelingen met de Wet BRP en de Wet BAG.

Hoe een punt wordt beslist:

- Een punt dat meer rollen raakt, wordt gesplitst: de keuze bij het team, de rechtsvraag bij de jurist.
- Verschillen jurist en beleidsmedewerker van mening, dan beslist de eindverantwoordelijke; beide adviezen worden vastgelegd.
- Een open lezing kiest niemand. De eindverantwoordelijke aanvaardt dat ze open meegaat, of vraagt het ministerie om duidelijkheid.

## Voorstel voor de afbakening

Per regeling het voorstel, de reden en wie beslist.

### In

- **Hrw 11 en 14; Hrb 3, 4, 5 en 35.** Regelvoorstellen; elk geraakt door ten minste één scenario. Beslist: team.
- **Hrw 18 (wie verplicht of bevoegd is tot opgave), als aangeleverd feit.** Hrb 4 lid 1 en Hrb 5 lid 1 vragen of de opgave van een bevoegd persoon komt. Of iemand bevoegd is, beoordeelt de Kamer; het model leest dat oordeel als feit met een vindplaats in Hrw 18. De impact van de keuzes staat onder "Wat het betekent als Hrw 18 binnenkomt". Besloten door het team op 8 december 2026; de rechtsvragen liggen bij de jurist.
- **Hrw 39 onder f, als grondslag.** Grondslag van de weigeringsgronden in Hrb 5 lid 2. Hoort in de `legal_basis` van Hrb 5; geen eigen logica. Beslist: jurist.
- **Awb (beschikking, bezwaar), via de procedure.** Inschrijving en weigering zijn besluiten (scenario 1, 5 en 10). De Awb staat op de branch volgens PDR 01. Beslist: team, na de keuze in PDR 01; of inschrijving en weigering besluiten zijn: jurist.

### Nader bekijken

- **Hrw 6 (welke rechtspersonen worden ingeschreven).** Scenario 4 veronderstelt een ingeschreven rechtspersoon. Mogelijk volstaat een aangeleverd feit. Beslist: jurist.
- **Hrw 19 lid 1 en 3, Dienstenwet.** Hrb 3 lid 3 noemt beide. De scenario's over opname van gegevens hebben ze niet nodig; het elektronische berichtenverkeer wel. Beslist: team, met de uitvoeringsdeskundige.
- **Kosteloze bevestiging van de inschrijving.** De NvT bij art. 3 noemt de bevestiging; de tekst van art. 3 noemt haar niet, in 2008 en nu. Grondslag nog niet gevonden. Beslist: jurist; ontbreekt de grondslag, dan een signaal aan de beleidsmedewerker van EZK.

### Naar `03-data-koppelingen`

- **Wet BRP, Wet BAG.** Hrb 5 lid 2 onder d vergelijkt met een ander basisregister. Het oordeel blijft bij de Kamer; de gegevens zijn een koppeling. Beslist: team, met advies van de privacyfunctionaris.

### Uit

- **Hrb 51 lid 3 en 4 (afscherming tegen inzage).** Gaat over inzage. Deze casus gaat over de opname van gegevens. Beslist: team.

## Bevindingen

Elk punt heeft een gewicht zoals in de testbaan: een *fout* houdt de keuring tegen, een *gat* wordt gedicht of met een reden vastgelegd, een *rechtsvraag* gaat open mee.

### Fout

- Hrb 3 leest `elektronische_uitwisseling_gewaarborgd` uit de Dienstenwet en uit Hrw 2007. Geen van beide levert die uitkomst.
- Hrb 3 heeft twee `untranslatables` met `accepted: false`, Hrb 4 één ("onverwijld"). De engine weigert die artikelen zolang ze niet zijn aanvaard of opgelost.

### Gat

- Hrb 4 en 5 hebben geen `produces.legal_character`. De Awb haakt dan niet aan en scenario 1, 5 en 10 kunnen het besluit niet tonen.
- Hrb 5 en Hrb 35 hebben nog geen model.
- Rekendatum: de Handelsregisterwet heeft logica vanaf 2025-07-16, de Awb met procedure geldt van 2026-01-01 tot en met 2026-06-03 (PDR 01). Scenario's die beide nodig hebben, kunnen nu alleen in dat venster rekenen.
- De editor voert per scenario één uitkomst uit (regelrecht #2182). Scenario's met meer uitkomsten worden rood.

### Rechtsvraag

- Oordeelsruimte: Hrb 3 lid 2 en Hrb 5 lid 2 zijn kan-bepalingen; "ervan overtuigd" in Hrb 4 lid 3 en Hrb 5 lid 1 is een oordeel van de Kamer. Die blijven aangeleverde feiten. Hoe de Kamer ze invult, stelt de beleidsmedewerker van de KVK voor; de jurist beoordeelt of het oordeelsruimte is.

## Wat het betekent als Hrw 18 binnenkomt

Hrb 4 lid 1 en Hrb 5 lid 1 vragen of de opgave afkomstig is van een bevoegd persoon. Hrw 18 zegt wie verplicht is tot opgave. Voor elk artikel op de rand van de afbakening beschrijft dit document wat er meekomt als het binnenkomt, en wat ontbreekt als het buiten blijft. Hrw 18 is het eerste.

### Wat Hrw 18 regelt

- Lid 1: degene aan wie de onderneming toebehoort, of ieder der bestuurders van een rechtspersoon uit Hrw 6.
- Lid 2: degene die belast is met de dagelijkse leiding.
- Lid 3 en 4: als niemand in Nederland is gevestigd, de leiding in Nederland, de leiding van de hoofdnederzetting of een gevolmachtigde handelsagent.
- Lid 5: een publiekrechtelijke rechtspersoon.
- Lid 6: bij algemene maatregel van bestuur kunnen andere personen worden aangewezen die verplicht of bevoegd zijn tot opgave.

### Wat Hrw 18 leest

- Hrw 5 en 6: welke ondernemingen en rechtspersonen worden ingeschreven.
- Hrb 6, via lid 6: extra verplichten (bestuurder van een publiekrechtelijke rechtspersoon, beheerder in Nederland, bewindvoerder). Hrb 6 lid 2 voegt per soort gegeven anderen toe en verwijst daarbij naar BW Boek 1 art. 390, de Wft (1:107, 5:34) en de Faillissementswet. Hrb 41a lid 2 maakt de griffier verplicht bij een bestuursverbod.
- Hrb 12: de gevolmachtigde handelsagent uit lid 4.
- Drie open begrippen: "toebehoort", "gevestigd" en "dagelijkse leiding". De MvT: "Wie belast is met de dagelijkse leiding van een rechtspersoon zal van geval tot geval moeten worden bepaald."

### Wat op Hrw 18 inwerkt

- Hrw 19 lid 1: "De daartoe verplichte personen doen" de opgaven die de Kamer nodig heeft.
- Hrw 20: termijnen. De eerste opgave van een onderneming valt in een periode van een week vóór tot een week na de start; andere opgaven uiterlijk een week na het feit.
- Hrw 47: het verbod om niet aan de opgaveplicht te voldoen. De Wet op de economische delicten noemt Hrw 27 en 47. Hrw 47a en 47b gaan alleen over de UBO-opgave.
- Hrb 4 lid 1 en Hrb 5 lid 1: de bevoegdheid.
- Hrb 50: gegevens die zijn opgenomen zonder opgave door een daartoe bevoegd persoon.
- Hrw 22a lid 6: inzage door degene die tot opgave verplicht is.

### Versies

- 2008: acht leden. Lid 6 en 7 regelden bij welke Kamer werd ingeschreven.
- Vanaf 2014-01-01: zes leden. Er is één Kamer; het oude lid 8 is lid 6.
- 2025-07-16: de inhoud lijkt gelijk aan 2014; de opmaak verschilt. Een klein verschil in de woordtelling is nog niet uitgezocht.
- Verouderde verwijzingen: de aanhef van het Hrb noemt nog "18, achtste lid". BW Boek 2 art. 77 en 188 verwezen in de versie van 2013 naar het vervallen lid 6 en 7.

### Keuze 1: uit

Hrb 4 lid 1 en Hrb 5 lid 1 hebben dan geen vindplaats voor de bevoegdheid. Scenario 5 kan draaien. De testbaan toont de bevoegdheid dan als onbeantwoorde vraag.

### Keuze 2: in als aangeleverd feit

Het model leest "de opgave is afkomstig van een bevoegd persoon" als oordeel van de Kamer, met Hrw 18 als vindplaats. Er komen geen regelingen bij. Dit is de keuze van het team (8 december 2026).

### Keuze 3: in als model

Hrw 18 wordt een afleiding van rechtsvorm, rol en vestigingsland naar "verplicht tot opgave". Dan komen Hrw 5 en 6, Hrb 6 en Hrb 12 binnen, en via Hrb 6 lid 2 nog meer verwijzingen. Er ontstaan drie rechtsvragen:

- **Verplicht of bevoegd.** Hrw 18 lid 1 tot en met 5 zegt "verplicht"; Hrb 4 en 5 vragen "bevoegd". De wettekst zegt niet dat elke verplichte ook bevoegd is. De NvT bij Hrb 6 spreekt van functionarissen "die bevoegd zijn tot het doen van opgave".
- **Een gemachtigde.** De MvT noemt aanlevering "door een ander dan degene die tot inschrijving verplicht is", met scholen waarvan OCW de gegevens aanlevert als voorbeeld. Een notaris of intermediair loopt via Awb 2:1. Dat artikel zit niet in de Awb van dit traject (PDR 01).
- **Dagelijkse leiding** blijft een open norm, die van geval tot geval wordt bepaald.

Nieuwe scenario's bij deze keuze:

- De voorzitter van een stichting zonder bestuurders in Nederland doet de opgave (lid 2; de MvT noemt "de voorzitter van een stichting").
- OCW levert de gegevens van een school aan; de school controleert ze (MvT).
- Een buitenlandse onderneming geeft op via een gevolmachtigde handelsagent (lid 4).
- Een vestiging wordt later dan een week opgegeven (Hrw 20). Dit hoort bij handhaving.

### Besluit

Team, 8 december 2026: Hrw 18 komt voor nu binnen als aangeleverd feit (keuze 2). De drie rechtsvragen bij keuze 3 gaan naar de jurist. Handhaving (Hrw 20 en 47, Wet op de economische delicten) blijft buiten de afbakening.

## Wat afvalt of een nieuwe bron nodig heeft

- De MvT zegt dat een onderneming wordt ingeschreven "bij de kamer waar zij haar hoofdvestiging heeft". De wet kent nu één Kamer (Hrw art. 1); dat deel van scenario 3 valt af.
- Hrb 3 lid 3 en 4, Hrb 4 lid 1 (uitzondering voor onderzoek in een andere lidstaat) en Hrb 5 lid 3 luiden nu anders dan in 2008. De toelichting bij die wijzigingen is nog niet gezocht.

## Open punten

- Akkoord van het team en de jurist op het voorstel voor de afbakening hierboven, en aanvaarding door de eindverantwoordelijke.
- Wie vervult in dit traject de rollen uit "Wie beslist"?
- Welke rekendatum gebruiken de scenario's, gegeven de keuze in PDR 01?
- Staan er scenario's in de editor die nog niet in git zijn vastgelegd?
- De scenario's staan hier als situaties. Ze worden pas Gherkin naast de wet als de bevindingen met gewicht *fout* zijn opgelost.
