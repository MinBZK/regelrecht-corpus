# Scope-bepaling (08-12-2026)

Voorstel voor de afbakening van dit traject: welke artikelen meedoen, wat de rand is en wat buiten valt. De besluiten liggen bij het team en de jurist; dit document legt ze voor.

## Werkwijze

De afbakening begint bij scenario's uit de toelichting bij de wet. Een situatie die de wetgever beschrijft, laat zien welke artikelen een casus raakt, ook buiten de regelvoorstellen. Daarna volgt de checklist uit het voorstel voor de afbakening (`frontend-poc-regelwerken/src/verkenning/afbakening.md` in regelrecht, branch `feat/validatie-afbakening`) als controle.

1. Bronnen gezocht via SRU op `repository.overheid.nl`, dossier 30 656 en Staatsblad 2008.
2. Per passage een situatie uitgeschreven, met vindplaats en citaat. Elk citaat is woordelijk tegen de bron gecontroleerd.
3. Elke situatie getoetst aan de tekst zoals die nu geldt (Handelsregisterwet 2007 versie 2025-07-16, Handelsregisterbesluit 2008 versie 2024-10-01).
4. Per situatie de geraakte artikelen bepaald uit de wettekst. Een controle via het spoor van de engine volgt als de scenario's draaien.
5. De modellen op de branch nagelopen (stand: commit `178edca808e`, 8 december 2026).

## Bronnen

- Memorie van toelichting Handelsregisterwet 200. (Kamerstukken II 2005/06, 30 656, nr. 3), bij de artikelen 9 tot en met 15.
- Nota van toelichting Handelsregisterbesluit 2008 (Stb. 2008, 240), bij de artikelen 3, 4 en 5.
- Nota naar aanleiding van het verslag (Kamerstukken II 2006/07, 30 656, nr. 6).
- Amendement nr. 14 (Kamerstukken II 2006/07, 30 656), dat artikel 39 onder f in de wet bracht: "de criteria om een inschrijving te weigeren".
- Ter vergelijking: Stb. 2024, 210 (wijziging Handelsregisterbesluit 2008).

## Scenario's

| # | Situatie | Herkomst | Raakt (regelvoorstellen vet) |
|---|---|---|---|
| 1 | Een onderneming geeft op het formulier een eerste vestiging op; de opgave is van een bevoegd persoon en juist. De Kamer schrijft in en kent een vestigingsnummer toe. | MvT: "Een onderneming zal altijd ten minste één vestiging hebben." en "Aan elke vestiging wordt een nummer toegekend." NvT art. 4: "Indien de kamer geen reden heeft om te twijfelen aan de bevoegdheid van de persoon en de juistheid van de inschrijving, wordt overgegaan tot inschrijving." | **Hrw 11 lid 1**, **Hrb 3 lid 1**, **Hrb 4 lid 1 en 3**, **Hrb 35**; Hrw 18, Hrw 19 lid 1; Awb |
| 2 | De Kamer ontvangt een verhuisbericht en aanvaardt dat als opgave van het nieuwe adres. | NvT art. 3: "Een voorbeeld hiervan is een ontvangen verhuisbericht van een onderneming." en "dit is een discretionaire bevoegdheid van de kamer en de opgave dient uiteraard wel volledig en ondertekend te zijn door een opgaveplichtige." | **Hrb 3 lid 2**, **Hrw 11 lid 1 onder c**; Hrw 18 |
| 3 | Een onderneming met een tweede vestiging wijst een hoofdvestiging aan. | MvT: "Indien er meerdere vestigingen zijn, wordt van de onderneming gevraagd één hoofdvestiging te kiezen." | **Hrw 11 lid 2** |
| 4 | Een stichting zonder onderneming geeft een vestiging op; opgenomen wordt de naam. | MvT: "Artikel 12 geeft aan welke authentieke gegevens over rechtspersonen in het register ingeschreven moeten worden, en 14 welke gegevens over de vestiging van een rechtspersoon worden opgenomen." | **Hrw 14**; Hrw 6, Hrw 18 lid 1 |
| 5 | De opgave komt van iemand die niet bevoegd is. De Kamer weigert. | NvT art. 5: "De kamer moet in een dergelijk geval de inschrijving weigeren." | **Hrb 4 lid 1**, **Hrb 5 lid 1**; Hrw 18; Awb |
| 6 | Een gegeven in de opgave wijkt af van een ander basisregister. De Kamer kan weigeren; het andere register is leidend. | NvT art. 5: "Wanneer een gegeven, bijvoorbeeld een op een bepaalde manier gespelde persoonsnaam, daarvan afwijkt, is de wijze waarop het gegeven in de gemeentelijke basisadministratie staat leidend." | **Hrb 5 lid 2 onder d**; Wet BRP. Voor een vestigingsadres mogelijk de Wet BAG; daar geeft de NvT geen voorbeeld van. |
| 7 | De opgave is onvolledig of de handtekening ontbreekt. De Kamer stelt in de gelegenheid aan te vullen, of weigert. | NvT art. 5: "bijvoorbeeld de handtekening ontbreekt" (onder a) en "indien de oprichtingsovereenkomst van een vennootschap andere vennoten noemt dan degenen die opgegeven zijn op het formulier" (onder b). | **Hrb 5 lid 2 onder a en b**, **Hrb 5 lid 3** |
| 8 | Een opgave tot wijziging botst met wat al is ingeschreven, bijvoorbeeld een datum van beëindiging vóór de datum van ingebruikname. | NvT art. 5 onder c: "een opgave wordt ingediend betreffende de uittreding van een bestuurder met een ingangsdatum die blijkens de bestaande inschrijving ligt vóór de datum van diens benoeming." De variant voor een vestiging is eigen. | **Hrb 5 lid 2 onder c**, **Hrw 11 lid 1 onder d** |
| 9 | De Kamer twijfelt aan de juistheid, vraagt bewijsstukken, en krijgt die niet. | NvT art. 4: "Voor dit onderzoek kan de kamer vragen om nadere bewijsstukken." NvT art. 5: "Indien dit bewijs achterwege blijft of niet overtuigend is, kan dit onderdeel worden ingeroepen." | **Hrb 4 lid 2**, **Hrb 5 lid 2 onder e** |
| 10 | Tegen een weigering wordt bezwaar gemaakt. | NvT art. 5: "Een dergelijke weigering is een besluit in de zin van de Algemene wet bestuursrecht, waartegen bezwaar en beroep openstaan." | **Hrb 5**; Awb |

## Voorstel voor de afbakening

| Artikel of regeling | Voorstel | Reden | Beslist |
|---|---|---|---|
| Hrw 11 en 14; Hrb 3, 4, 5 en 35 | in | Regelvoorstellen; elk geraakt door ten minste één scenario. | team |
| Hrw 18 (wie verplicht of bevoegd is tot opgave) | in, als aangeleverd feit | Hrb 4 lid 1 en Hrb 5 lid 1 vragen of de opgave van een bevoegd persoon komt. Of iemand bevoegd is, beoordeelt de Kamer; het model leest dat oordeel als feit met een vindplaats in Hrw 18. | jurist |
| Hrw 39 onder f | in, als grondslag | Grondslag van de weigeringsgronden in Hrb 5 lid 2. Hoort in de `legal_basis` van Hrb 5; geen eigen logica. | jurist |
| Awb (beschikking, bezwaar) | in, via de procedure | Inschrijving en weigering zijn besluiten (scenario 1, 5, 10). De Awb staat op de branch volgens PDR 01. | team, na de keuze in PDR 01 |
| Hrw 6 (welke rechtspersonen worden ingeschreven) | nader bekijken | Scenario 4 veronderstelt een ingeschreven rechtspersoon. Mogelijk volstaat een aangeleverd feit. | jurist |
| Hrw 19 lid 1 en 3, Dienstenwet | nader bekijken | Hrb 3 lid 3 noemt beide. De scenario's over opname van gegevens hebben ze niet nodig; het elektronische berichtenverkeer wel. | team |
| Wet BRP, Wet BAG | naar `03-data-koppelingen` | Hrb 5 lid 2 onder d vergelijkt met een ander basisregister. Het oordeel blijft bij de Kamer; de gegevens zijn een koppeling. | team |
| Hrb 51 lid 3 en 4 (afscherming tegen inzage) | uit | Gaat over inzage. Deze casus gaat over de opname van gegevens. | team |
| Kosteloze bevestiging van de inschrijving | nader bekijken | De NvT bij art. 3 noemt de bevestiging; de tekst van art. 3 noemt haar niet, in 2008 en nu. Grondslag nog niet gevonden. | jurist |

## Bevindingen

Elk punt heeft een gewicht zoals in de testbaan: een *fout* houdt de keuring tegen, een *gat* wordt gedicht of met een reden vastgelegd, een *rechtsvraag* gaat open mee.

| Bevinding | Gewicht |
|---|---|
| Hrb 3 leest `elektronische_uitwisseling_gewaarborgd` uit de Dienstenwet en uit Hrw 2007. Geen van beide levert die uitkomst. | fout |
| Hrb 3 heeft twee `untranslatables` met `accepted: false`, Hrb 4 één ("onverwijld"). De engine weigert die artikelen zolang ze niet zijn aanvaard of opgelost. | fout |
| Hrb 4 en 5 hebben geen `produces.legal_character`. De Awb haakt dan niet aan en scenario 1, 5 en 10 kunnen het besluit niet tonen. | gat |
| Hrb 5 en Hrb 35 hebben nog geen model. | gat |
| Rekendatum: de Handelsregisterwet heeft logica vanaf 2025-07-16, de Awb met procedure geldt van 2026-01-01 tot en met 2026-06-03 (PDR 01). Scenario's die beide nodig hebben, kunnen nu alleen in dat venster rekenen. | gat |
| De editor voert per scenario één uitkomst uit (regelrecht #2182). Scenario's met meer uitkomsten worden rood. | gat |
| Oordeelsruimte: Hrb 3 lid 2 en Hrb 5 lid 2 zijn kan-bepalingen; "ervan overtuigd" in Hrb 4 lid 3 en Hrb 5 lid 1 is een oordeel van de Kamer. Die blijven aangeleverde feiten. | rechtsvraag |

## Wat afvalt of een nieuwe bron nodig heeft

- De MvT zegt dat een onderneming wordt ingeschreven "bij de kamer waar zij haar hoofdvestiging heeft". De wet kent nu één Kamer (Hrw art. 1); dat deel van scenario 3 valt af.
- Hrb 3 lid 3 en 4, Hrb 4 lid 1 (uitzondering voor onderzoek in een andere lidstaat) en Hrb 5 lid 3 luiden nu anders dan in 2008. De toelichting bij die wijzigingen is nog niet gezocht.

## Open punten

- Akkoord van het team en de jurist op het voorstel voor de afbakening hierboven.
- Welke rekendatum gebruiken de scenario's, gegeven de keuze in PDR 01?
- Staan er scenario's in de editor die nog niet in git zijn vastgelegd?
- De scenario's staan hier als situaties. Ze worden pas Gherkin naast de wet als de bevindingen met gewicht *fout* zijn opgelost.
