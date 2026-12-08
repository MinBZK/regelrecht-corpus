# PDR 04: Gegevens uit het handelsregister en de BAG komen voor nu uit twee API's en staan in de scenario's als vaste rijen

Datum: 2026-12-08

## Status

Voorgesteld

## Besluit

1. Het aantal vestigingen (Hrw 11 lid 2, Hrw 14 lid 2) komt voor nu uit de nep-KVK-API, met fictieve gegevens.
2. Het post- en bezoekadres van een vestiging (Hrw 11 lid 1 onder c) komt uit de BAG API Individuele Bevragingen v2 van het Kadaster.
3. De engine haalt niets live op. De koppeling met beide API's komt in de digitale assistent (repository `moza-poc-digitale-assistent`): die haalt de gegevens op en zet ze om naar invoer met herkomst. In de scenario's staan die rijen als vaste datatabel.
4. Alle andere invoer blijft voorlopig een parameter, met het eindpunt uit `03-data-koppelingen`.

## Achtergrond

Team, 8 december 2026: vastleggen welke bronnen dit traject voor nu waar vandaan haalt. Het team heeft een API-sleutel voor de BAG API Individuele Bevragingen en een nep-KVK-API.

Aanleiding zijn de open punten in `03-data-koppelingen`: komt het aantal vestigingen uit het handelsregister of uit de opgave, en neemt het model het adres op met de BAG als bron (Wet BAG 35)?

Team, later op 8 december 2026: de koppeling hoort in de digitale assistent. Het moza-portaal is de interface.

## Overweging

- De engine rekent deterministisch. De scenario's staan in een publieke repository en moeten bij elke run dezelfde uitkomst geven. Een live API in een scenario hangt af van het netwerk, de sleutel en de stand van het register op die dag.
- De engine krijgt externe gegevens via de `DataSourceRegistry` (`packages/engine/src/data_source.rs` in de regelrecht-repository): de aanroeper zet rijen klaar, de engine zoekt een waarde op met de naam van de invoer en de parameters van het artikel. In een scenario is dat de stap `Given the following "<bron>" data with key "<sleutel>":`. Een invoer met `source: {}` zonder rij is onbekend; een rij met `null` is afwezig (RFC-036).
- De richtlijnen van het Kadaster (23 augustus 2022, laatst bijgewerkt juni 2023) zeggen dat de BAG API "bedoeld [is] voor het rechtstreeks opvragen van gegevens van 1 of een paar objecten uit de LV-BAG" en "expliciet niet bedoeld voor bulkbevragingen" die in een database worden verwerkt. De scenario's hebben enkele adressen nodig.
- Wet BAG 35 verplicht een bestuursorgaan het authentieke gegeven uit de BAG te gebruiken. Het adres uit de BAG halen sluit daarop aan.
- Fictieve gegevens van ondernemingen houden echte inschrijvingen uit de publieke repository.
- De digitale assistent heeft deze koppeling al grotendeels: een KvK-server die ook de BAG bevraagt, met de sleutel op de server, en een feitenlaag die elk gegeven met zijn herkomst doorgeeft. Het moza-portaal is de interface en hoort geen bronnen te bevragen.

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

**Waar de koppeling staat**

- Model (regelwerk op deze branch): alleen `source: {}` met een beschrijving van het gegeven. Geen API, adres of sleutel.
- Scenario's (`scenarios/` naast het regelwerk): vaste rijen met fictieve nummers.
- Binding (welke bron, welk veld, welke sleutel, wat een ontbrekende rij betekent): beschreven in `03-data-koppelingen`, per invoer. De regelrecht-repository kent een bindingsbestand alleen voor de demo (`corpus/demo/bindings.yaml`); dit traject maakt geen eigen formaat.
- Koppeling (code die de API aanroept): in de digitale assistent, `origin/main` op 26 november 2026:
  - `services/mcp/kvk/server.py`: basisprofiel, vestigingen, vestigingsprofiel en eigenaar uit de KvK Test API (`api.kvk.nl/test/api/v1/basisprofielen`), aangevuld met eigen mockgegevens; verrijkt met de BAG API Individuele Bevragingen op postcode en huisnummer, met `BAG_API_KEY` uit de `.env` van de server;
  - het KvK-nummer bepaalt de host uit de sessie (PDR-009 van die repository), met een lijst van toegestane fictieve nummers;
  - `services/host/feiten.py`: zet de antwoorden om naar vaste namen, elk met `waarde`, `bron` en `soort`.
- Wat de digitale assistent nog mist voor dit traject: het aantal vestigingen (`totaalAantalVestigingen`) als feit, en het adres via `nummerAanduidingId` uit de KvK-`geoData` in plaats van via postcode en huisnummer.
- Op langere termijn stelt RFC-048 (Proposed) voor dat externe gegevens via een cel lopen, met de koppeling in beleid en een grondslag (RFC-056).

**Per invoer**

- `heeft_meerdere_vestigingen` (Hrw 11 lid 2) en `rechtspersoon_heeft_meerdere_vestigingen` (Hrw 14 lid 2): uit `totaalAantalVestigingen` van de nep-KVK-API. Bij een eerste inschrijving staat er nog niets in het register; dan komt het gegeven uit de opgave.
- Post- en bezoekadres (Hrw 11 lid 1 onder c): postcode en huisnummer uit de nep-KVK-API, het adres zelf uit de BAG. Het model neemt het adres nu niet als invoer; dat vraagt een wijziging van het model.
- Hrb 5 lid 2 onder c en d blijven een bevinding van de Kamer. De rijen uit beide API's zijn het materiaal waarmee de Kamer vergelijkt.
- `aan_rechtspersoon_behoort_onderneming_toe` (Hrw 14 lid 1): blijft een parameter tot de jurist Hrw 6 heeft beoordeeld.
- Persoonsgegevens (BRP) en eerder onderzoek in een andere lidstaat (Hrb 4 lid 1): geen bron beschikbaar; blijven een parameter.

## Impact

- Datamodel: nog geen wijziging. Een invoer omzetten van parameter naar `source: {}` is een volgende stap, per invoer met dezelfde 13 scenario's (het omlegexperiment uit `03-data-koppelingen`).
- Andere componenten: de digitale assistent krijgt de feiten van dit traject erbij. Die rekent niets; alleen de engine rekent. Het moza-portaal blijft de interface.
- Gebruikers (editor): scenario's krijgen datatabellen naast de parameters.
- Ontwikkelteam: de BAG-sleutel staat buiten de repository; scenario's draaien zonder sleutel.
- Niet gedraaid: nog geen bevraging van de BAG API of de nep-KVK-API. Een testomgeving van de BAG API staat niet in de gelezen documentatie.

**Open punten**

- Welke nep-KVK-API geldt: de KVK-mock van het moza-portaal (`API_URL_KVK_MOCK`), of de KvK Test API met de mockgegevens van de digitale assistent? Beslist: team.
- Hoe roept het traject de koppeling aan zonder taalmodel ertussen? In `services/host/regelloop.py` stuurt de regel: de lus haalt op wat `execute_law` als ontbrekend meldt, zonder dat het taalmodel orkestreert. Dat past bij een invoer met `source: {}` die zonder rij onbekend is. Of de lus de invoer van dit traject kan ophalen, is niet uitgezocht. Beslist: team.
- Echte adressen uit de BAG naast fictieve ondernemingen in een publieke repository: welke adressen kiest het traject? Beslist: team.
- Hrw 14 lid 1 en Hrw 6. Beslist: jurist (`02-scope-bepaling`).

## Alternatieven

1. **De API's live aanroepen tijdens de scenario's.** De uitkomst hangt dan af van netwerk, sleutel en de stand van het register, en een run zonder sleutel faalt. Niet gekozen.
2. **BAG Extract of BAG GeoPackage.** Bedoeld voor bulk; de scenario's hebben enkele adressen nodig. Niet gekozen.
3. **Alles als parameter houden.** De koppeling met het register wordt dan niet getoetst, en het verschil tussen afwezig en onbekend blijft onzichtbaar. Niet gekozen.
4. **De echte KVK-API.** Brengt gegevens van bestaande ondernemingen in een publieke repository. Niet gekozen.
5. **De koppeling in het moza-portaal.** Het portaal is de interface; bronnen bevragen hoort er niet in, en de BAG-sleutel moet op een server staan. Niet gekozen.
6. **Een eigen adapter in dit traject.** De digitale assistent heeft de KvK- en BAG-koppeling al, met de sleutel op de server en herkomst per feit. Een tweede koppeling ernaast loopt uit de pas. Niet gekozen.
