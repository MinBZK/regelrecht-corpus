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

## Vraag, invoer en uitkomst

De vraag van het traject: welke gegevens over een vestiging komen in het handelsregister, hoe wordt de opgave gedaan, en schrijft de Kamer in of weigert zij?

Per artikel met een model staat hieronder de vraag, de invoer en de uitkomst, met de namen uit het regelwerk (stand: commit `163f80e56a8`). Alle invoer is nu een parameter: degene die de berekening start, levert de waarde aan. Geen enkel model haalt invoer uit een bron of uit een ander artikel.

### Hrw 11: gegevens over de vestiging van een onderneming

- **Vraag.** Welke gegevens over de vestiging worden opgenomen, en wordt een hoofdvestiging opgenomen?
- **Invoer.** Of de onderneming meerdere vestigingen heeft (`heeft_meerdere_vestigingen`).
- **Uitkomst.** De op te nemen gegevens (`op_te_nemen_gegevens_vestiging`) en of de hoofdvestiging of hoofdnederzetting wordt opgenomen (`hoofdvestiging_of_hoofdnederzetting_wordt_opgenomen`).

### Hrw 14: gegevens over de vestiging van een rechtspersoon

- **Vraag.** Welke gegevens over de vestiging van een rechtspersoon worden opgenomen, en wordt een hoofdvestiging opgenomen?
- **Invoer.** Of aan de rechtspersoon een onderneming toebehoort (`aan_rechtspersoon_behoort_onderneming_toe`) en of de rechtspersoon meerdere vestigingen heeft (`rechtspersoon_heeft_meerdere_vestigingen`).
- **Uitkomst.** De op te nemen gegevens (`op_te_nemen_gegevens_vestiging_rechtspersoon`) en of de hoofdvestiging of hoofdnederzetting wordt opgenomen (`hoofdvestiging_of_hoofdnederzetting_rechtspersoon_wordt_opgenomen`).

### Hrb 35: extra gegevens

- **Vraag.** Welke extra gegevens van de vestiging worden opgenomen?
- **Invoer.** Telefoonnummer, e-mailadres, internetadres en een korte aanduiding van de activiteiten van de vestiging (`telefoonnummer_vestiging`, `e_mailadres_vestiging`, `internetadres_vestiging`, `korte_aanduiding_uitgeoefende_activiteiten_vestiging`).
- **Uitkomst.** Per gegeven wat wordt opgenomen (`op_te_nemen_telefoonnummer_vestiging`, `op_te_nemen_e_mailadres_vestiging`, `op_te_nemen_internetadres_vestiging`, `op_te_nemen_korte_aanduiding_uitgeoefende_activiteiten_vestiging`).

### Hrb 3: de opgave

- **Vraag.** Moet de opgave met het formulier van de Kamer, en moet de Kamer elektronische ontvangst mogelijk maken?
- **Invoer.**
  - Of de Kamer instemt met opgave op een andere wijze (`kamer_stemt_in_met_opgave_op_andere_wijze`).
  - Of er een plicht tot neerlegging is op grond van richtlijn 68/151/EEG (`plicht_tot_neerlegging_op_grond_van_richtlijn_68_151_eeg`).
  - Of de Kamer al zorgt voor elektronische uitwisseling op grond van de Dienstenwet (`kamer_draagt_zorg_voor_elektronische_uitwisseling_op_grond_van_dienstenwet`) of op grond van artikel 19 van de wet (`kamer_draagt_zorg_voor_elektronische_uitwisseling_op_grond_van_artikel_19_wet`).
- **Uitkomst.** Of opgave met het formulier vereist is (`opgave_met_formulier_van_de_kamer_vereist`), of het formulier kosteloos verkrijgbaar is (`formulier_kosteloos_verkrijgbaar`) en of de Kamer elektronische ontvangst mogelijk moet maken (`kamer_moet_elektronische_ontvangst_mogelijk_maken`).

### Hrb 4: inschrijven

- **Vraag.** Moet de Kamer de opgave onderzoeken, mag zij bewijsstukken vragen, en gaat zij over tot inschrijving?
- **Invoer.**
  - Of al een onderzoek naar gelijkwaardige eisen is verricht (`onderzoek_naar_gelijkwaardige_eisen_reeds_verricht_in_nl_eu_of_eer`) en of daaruit blijkt dat de opgave voldoet (`uit_eerder_onderzoek_blijkt_dat_opgave_aan_eisen_voldoet`).
  - Of de Kamer onderzoek verricht (`kamer_verricht_onderzoek`).
  - Het oordeel van de Kamer: de opgave is door een bevoegde gedaan (`kamer_overtuigd_dat_opgave_door_bevoegde_is_gedaan`) en de opgave is juist (`kamer_oordeelt_dat_opgave_juist_is`).
- **Uitkomst.** Of de Kamer bevoegdheid en juistheid moet onderzoeken (`kamer_moet_bevoegdheid_en_juistheid_opgave_onderzoeken`), of zij nadere bewijsstukken mag vragen (`kamer_mag_nadere_bewijsstukken_vragen`) en of zij inschrijft (`kamer_gaat_over_tot_inschrijving`). Het artikel levert een beschikking.

### Hrb 5: weigeren

- **Vraag.** Moet of mag de Kamer de inschrijving weigeren, en stelt zij de opgave weer ter beschikking?
- **Invoer.**
  - Het oordeel van de Kamer dat de opgave van een bevoegd persoon komt (`kamer_overtuigd_dat_opgave_afkomstig_is_van_bevoegd_persoon`).
  - De weigeringsgronden van lid 2: strijd met wettelijk voorschrift, openbare orde of goede zeden (`opgave_strijdig_met_wettelijk_voorschrift_recht_openbare_orde_of_goede_zeden`); innerlijk strijdig of onvolledig (`opgave_innerlijk_strijdig_of_onvolledig`); strijd met wat al is opgenomen (`opgave_strijdig_met_reeds_opgenomen_gegevens`); strijd met een ander basisregister (`opgave_strijdig_met_gegevens_uit_ander_basisregister`); gerede twijfel over de juistheid (`kamer_heeft_gerede_twijfel_over_juistheid_opgave`).
  - Of de Kamer gelegenheid heeft gegeven de opgave aan te vullen of te wijzigen (`kamer_heeft_gelegenheid_gesteld_opgave_aan_te_vullen_of_te_wijzigen`).
  - Of terbeschikkingstelling van de opgave nodig is (`terbeschikkingstelling_van_opgave_nodig`).
- **Uitkomst.** Of de Kamer moet weigeren (`kamer_moet_inschrijving_weigeren`), mag weigeren (`kamer_mag_inschrijving_weigeren`) en de opgave weer ter beschikking stelt (`kamer_stelt_opgave_weer_ter_beschikking`). Het artikel levert een beschikking (afwijzing).

### Wat hieruit volgt

- De oordelen van de Kamer (bevoegdheid, juistheid, strijd, twijfel) komen als feit binnen. Het regelwerk rekent met het oordeel en vormt het oordeel zelf niet.
- De feiten die in het ontwerp van PDR 04 uit een register komen, zijn nu parameters. Dat geldt voor `heeft_meerdere_vestigingen` (Hrw 11), `opgave_strijdig_met_reeds_opgenomen_gegevens` en `opgave_strijdig_met_gegevens_uit_ander_basisregister` (Hrb 5).
- De uitkomsten van het ene artikel zijn geen invoer van het andere. De samenhang in het diagram staat in de wettekst en nog niet in het regelwerk.

## Kanttekeningen

- De pijlen volgen de tekst van `02-scope-bepaling.md`. In het regelwerk verwijzen de modellen van de Handelsregisterwet en het Handelsregisterbesluit nog niet naar elkaar.
- De koppeling met het handelsregister en de BAG komt uit PDR 04 (status Voorgesteld) en is nog niet gebouwd.
- De BRP staat in `02-scope-bepaling.md` als koppeling. PDR 04 gaat over het handelsregister en de BAG.
