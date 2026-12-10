# Stelsel (10-12-2026)

Overzicht van de regelingen in dit traject en hoe ze op elkaar aansluiten. Getekend uit `02-scope-bepaling.md` en PDR 04 (stand: commit `50d729c622c`, 8 december 2026). Onder het diagram staat hetzelfde als lijst.

```mermaid
flowchart TD
  subgraph Hrw["Handelsregisterwet 2007 (versie 2025-07-16)"]
    H11["art. 11: gegevens vestiging onderneming (model)"]
    H14["art. 14: gegevens vestiging rechtspersoon (model)"]
    H18["art. 18: wie opgave doet (aangeleverd feit)"]
    H19["art. 19: elektronische uitwisseling (aangeleverd feit)"]
    H39["art. 39 onder f: grondslag weigeringsgronden"]
    H6["art. 6: welke rechtspersonen (nader bekijken)"]
  end

  subgraph Hrb["Handelsregisterbesluit 2008 (versie 2024-10-01)"]
    B3["art. 3: opgave (model)"]
    B4["art. 4: inschrijven (model, beschikking)"]
    B5["art. 5: weigeren (model, beschikking afwijzing)"]
    B35["art. 35: extra gegevens (model)"]
  end

  subgraph Awb["Awb (versie 2026-01-01, PDR 03)"]
    AB["procedure beschikking"]
    ABZ["bezwaar en beroep"]
  end

  subgraph Bron["Bronnen (03-data-koppelingen, PDR 04)"]
    KVK["Handelsregister (KvK)"]
    BAG["BAG"]
    BRP["BRP"]
  end

  DW["Dienstenwet (aangeleverd feit)"]
  DA["Digitale assistent: haalt gegevens op met herkomst"]

  H39 -->|grondslag| B5
  H18 -->|bevoegd persoon| B4
  H18 -->|bevoegd persoon| B5
  H19 --> B3
  DW --> B3
  B3 -->|opgave| B4
  B3 -->|opgave| B5
  B35 --> H11
  B4 -->|inschrijving| H11
  B4 -->|inschrijving| H14
  H6 -.-> H14
  B4 -->|besluit| AB
  B5 -->|besluit| AB
  AB --> ABZ
  BAG -->|strijd met ander basisregister| B5
  BRP -->|strijd met ander basisregister| B5
  KVK -->|aantal vestigingen, wat al is ingeschreven| H11
  DA --> KVK
  DA --> BAG
```

## Als lijst

### Handelsregisterwet 2007 (versie 2025-07-16)

- Art. 11: gegevens over de vestiging van een onderneming. Met model.
- Art. 14: gegevens over de vestiging van een rechtspersoon. Met model.
- Art. 18: wie verplicht of bevoegd is tot opgave. Aangeleverd feit voor Hrb 4 en 5.
- Art. 19: elektronische uitwisseling. Aangeleverd feit voor Hrb 3.
- Art. 39 onder f: grondslag van de weigeringsgronden in Hrb 5.
- Art. 6: welke rechtspersonen worden ingeschreven. Nader bekijken; raakt art. 14.

### Handelsregisterbesluit 2008 (versie 2024-10-01)

- Art. 3: de opgave. Met model. Leidt naar art. 4 of art. 5.
- Art. 4: inschrijven. Met model; levert een beschikking.
- Art. 5: weigeren. Met model; levert een beschikking (afwijzing).
- Art. 35: extra gegevens. Met model; hoort bij de gegevens van Hrw 11.

### Awb (versie 2026-01-01, PDR 03)

- De procedure beschikking volgt op Hrb 4 en Hrb 5.
- Daarna bezwaar en beroep.

### Bronnen (`03-data-koppelingen`, PDR 04)

- Handelsregister (KvK): aantal vestigingen en wat al is ingeschreven, voor Hrw 11.
- BAG en BRP: strijd met een ander basisregister, voor Hrb 5 lid 2 onder d.
- Dienstenwet: aangeleverd feit voor Hrb 3.
- De digitale assistent haalt de gegevens van het handelsregister en de BAG op, met herkomst.

## Kanttekeningen

- De pijlen volgen de tekst van `02-scope-bepaling.md`. In het regelwerk verwijzen de modellen van de Handelsregisterwet en het Handelsregisterbesluit nog niet naar elkaar.
- De koppeling met het handelsregister en de BAG komt uit PDR 04 (status Voorgesteld) en is nog niet gebouwd.
- De BRP staat in `02-scope-bepaling.md` als koppeling. PDR 04 gaat over het handelsregister en de BAG.
