# PDR 04: Gegevens uit het handelsregister en de BAG komen voor nu uit twee API's en staan in de scenario's als vaste rijen

Datum: 2026-12-08

## Status

Voorgesteld

## Besluit

1. Het aantal vestigingen (Hrw 11 lid 2, Hrw 14 lid 2) komt voor nu uit de nep-KVK-API, met fictieve gegevens.
2. Het post- en bezoekadres van een vestiging (Hrw 11 lid 1 onder c) komt uit de BAG API Individuele Bevragingen v2 van het Kadaster.
3. De engine haalt niets live op. Een adapter buiten de engine zet het antwoord van een API om naar rijen; in de scenario's staan die rijen als vaste datatabel.
4. Alle andere invoer blijft voorlopig een parameter, met het eindpunt uit `03-data-koppelingen`.

## Achtergrond

Team, 8 december 2026: vastleggen welke bronnen dit traject voor nu waar vandaan haalt. Het team heeft een API-sleutel voor de BAG API Individuele Bevragingen en een nep-KVK-API.

Aanleiding zijn de open punten in `03-data-koppelingen`: komt het aantal vestigingen uit het handelsregister of uit de opgave, en neemt het model het adres op met de BAG als bron (Wet BAG 35)?

## Overweging

- De engine rekent deterministisch. De scenario's staan in een publieke repository en moeten bij elke run dezelfde uitkomst geven. Een live API in een scenario hangt af van het netwerk, de sleutel en de stand van het register op die dag.
- De engine krijgt externe gegevens via de `DataSourceRegistry` (`packages/engine/src/data_source.rs` in de regelrecht-repository): de aanroeper zet rijen klaar, de engine zoekt een waarde op met de naam van de invoer en de parameters van het artikel. In een scenario is dat de stap `Given the following "<bron>" data with key "<sleutel>":`. Een invoer met `source: {}` zonder rij is onbekend; een rij met `null` is afwezig (RFC-036).
- De richtlijnen van het Kadaster (23 augustus 2022, laatst bijgewerkt juni 2023) zeggen dat de BAG API "bedoeld [is] voor het rechtstreeks opvragen van gegevens van 1 of een paar objecten uit de LV-BAG" en "expliciet niet bedoeld voor bulkbevragingen" die in een database worden verwerkt. De scenario's hebben enkele adressen nodig.
- Wet BAG 35 verplicht een bestuursorgaan het authentieke gegeven uit de BAG te gebruiken. Het adres uit de BAG halen sluit daarop aan.
- Fictieve gegevens van ondernemingen houden echte inschrijvingen uit de publieke repository.

## Details

**BAG API Individuele Bevragingen v2**

- Productie: `https://api.bag.kadaster.nl/lvbag/individuelebevragingen/v2/` (lvbag/BAG-API, `Getting started.md`).
- De sleutel gaat mee in de header `X-Api-Key`. `Accept-Crs` is nodig bij een antwoord met geometrie.
- Adres zoeken: `/adressen?postcode=<postcode>&huisnummer=<huisnummer>`.
- Limiet volgens de richtlijnen: 50.000 bevragingen per dag en 50 per seconde.
- De sleutel staat in een `.env` buiten elke repository en komt in geen commit.

**Nep-KVK-API**

- Volgt de vorm van de KVK Basisprofiel-API: `/basisprofielen/{kvkNummer}`, `/basisprofielen/{kvkNummer}/vestigingen`, `/basisprofielen/{kvkNummer}/hoofdvestiging` en `/basisprofielen/{kvkNummer}/eigenaar`. Het is de KVK-mock van het moza-portaal (`API_URL_KVK_MOCK`; client in `src/network/kvk/basisprofiel/generated.ts`), bevestigd door het team op 8 december 2026.
- Velden die de modellen raken: `totaalAantalVestigingen`, `indHoofdvestiging`, de `adressen` van een vestiging (postcode, huisnummer) en `rechtsvorm` van de eigenaar.

**Per invoer**

- `heeft_meerdere_vestigingen` (Hrw 11 lid 2) en `rechtspersoon_heeft_meerdere_vestigingen` (Hrw 14 lid 2): uit `totaalAantalVestigingen` van de nep-KVK-API. Bij een eerste inschrijving staat er nog niets in het register; dan komt het gegeven uit de opgave.
- Post- en bezoekadres (Hrw 11 lid 1 onder c): postcode en huisnummer uit de nep-KVK-API, het adres zelf uit de BAG. Het model neemt het adres nu niet als invoer; dat vraagt een wijziging van het model.
- Hrb 5 lid 2 onder c en d blijven een bevinding van de Kamer. De rijen uit beide API's zijn het materiaal waarmee de Kamer vergelijkt.
- `aan_rechtspersoon_behoort_onderneming_toe` (Hrw 14 lid 1): blijft een parameter tot de jurist Hrw 6 heeft beoordeeld.
- Persoonsgegevens (BRP) en eerder onderzoek in een andere lidstaat (Hrb 4 lid 1): geen bron beschikbaar; blijven een parameter.

## Impact

- Datamodel: nog geen wijziging. Een invoer omzetten van parameter naar `source: {}` is een volgende stap, per invoer met dezelfde 13 scenario's (het omlegexperiment uit `03-data-koppelingen`).
- Andere componenten: er komt een adapter die een API bevraagt en rijen schrijft. Die rekent niets; alleen de engine rekent.
- Gebruikers (editor): scenario's krijgen datatabellen naast de parameters.
- Ontwikkelteam: de BAG-sleutel staat buiten de repository; scenario's draaien zonder sleutel.
- Niet gedraaid: nog geen bevraging van de BAG API of de nep-KVK-API. Een testomgeving van de BAG API staat niet in de gelezen documentatie.

**Open punten**

- Op welk adres draait de KVK-mock van het moza-portaal voor dit traject? Beslist: team.
- Echte adressen uit de BAG naast fictieve ondernemingen in een publieke repository: welke adressen kiest het traject? Beslist: team.
- Waar komt de adapter te staan? Beslist: team.
- Hrw 14 lid 1 en Hrw 6. Beslist: jurist (`02-scope-bepaling`).

## Alternatieven

1. **De API's live aanroepen tijdens de scenario's.** De uitkomst hangt dan af van netwerk, sleutel en de stand van het register, en een run zonder sleutel faalt. Niet gekozen.
2. **BAG Extract of BAG GeoPackage.** Bedoeld voor bulk; de scenario's hebben enkele adressen nodig. Niet gekozen.
3. **Alles als parameter houden.** De koppeling met het register wordt dan niet getoetst, en het verschil tussen afwezig en onbekend blijft onzichtbaar. Niet gekozen.
4. **De echte KVK-API.** Brengt gegevens van bestaande ondernemingen in een publieke repository. Niet gekozen.
