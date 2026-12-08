# Data-koppelingen (08-12-2026)

Dit werkdocument gaat na waar elke invoer van de modellen vandaan komt: van de Kamer zelf, van wie de opgave doet, uit een register, of van een andere organisatie. Het volgt op `02-scope-bepaling`; de afbakening en de besluiten van het team daar gelden hier.

## Werkwijze

De indeling komt uit de verkenning "Drie lagen" in regelrecht PR #2180 (draft, `frontend-poc-regelwerken/src/verkenning/drie-lagen.md`).

1. Elke invoer van Hrw 11 en 14 en Hrb 3, 4, 5 en 35 krijgt één eindpunt:
   - **Bevinding van de Kamer**: een feit dat de Kamer zelf vaststelt. Wie het niet eens is, kan pas in bezwaar opkomen.
   - **Aanlevering**: wie de opgave doet, levert het gegeven (Awb 4:2).
   - **Register**: een gezaghebbende bron. Daar kan "geen waarde" een feit zijn (afwezig) in plaats van onbekend (RFC-036).
   - **Ander regelwerk**: de wet bepaalt de waarde (`source.regulation`).
   - **Andere organisatie**: een gegeven van een ander orgaan. Dat mag alleen met een grondslag (RFC-056).
2. Per invoer: bron en eigenaar, grondslag om het gegeven te gebruiken, wat afwezigheid betekent, en wie beslist.
3. Twee toetsvragen uit #2180: komt het gegeven van wie het mag leveren, met grondslag? Vragen we iets wat een register al heeft?

Rekendatum 1 maart 2026, zoals in de scenario's. De versies: Hrw 2025-07-16, Hrb 2024-10-01, Wet BRP 2025-11-11, Wet BAG 2025-02-12.

## Grondslagen voor het gebruik van gegevens

- **Hrw 15.** De gegevens uit Hrw 9 tot en met 14 zijn authentieke gegevens.
- **Hrw 30 en 32.** Een bestuursorgaan gebruikt een authentiek gegeven uit het handelsregister en meldt gerede twijfel aan de Kamer. Dit gaat over afnemers van het handelsregister en valt buiten deze fase.
- **Hrw 38 lid 1.** Heeft de Kamer zelf gerede twijfel over een authentiek gegeven, dan zijn Hrw 33 tot en met 36 van overeenkomstige toepassing.
- **Hrb 43 en 44.** Persoonlijke gegevens van natuurlijke personen worden overgenomen uit de basisregistratie personen, met uitzondering van de handtekening, en verschillen daarvan ten hoogste 72 uur.
- **Wet BRP 1.7.** Een bestuursorgaan dat informatie over een ingeschrevene nodig heeft die als authentiek gegeven in de basisregistratie staat, gebruikt dat gegeven.
- **Wet BAG 35.** Een bestuursorgaan dat een gegeven nodig heeft dat als authentiek gegeven in de basisregistratie adressen en gebouwen staat, gebruikt dat gegeven.

## Per invoer

### Bevinding van de Kamer (geen koppeling)

Deze invoer blijft een aangeleverd feit; dat besloot het team in `02-scope-bepaling`. Een koppeling kan het oordeel niet vervangen.

- Hrb 3 lid 2: `kamer_stemt_in_met_opgave_op_andere_wijze`.
- Hrb 4: `kamer_verricht_onderzoek`, `kamer_overtuigd_dat_opgave_door_bevoegde_is_gedaan`, `kamer_oordeelt_dat_opgave_juist_is`.
- Hrb 5: `kamer_overtuigd_dat_opgave_afkomstig_is_van_bevoegd_persoon`, onderdeel a (`opgave_strijdig_met_wettelijk_voorschrift_recht_openbare_orde_of_goede_zeden`), onderdeel b (`opgave_innerlijk_strijdig_of_onvolledig`), onderdeel e (`kamer_heeft_gerede_twijfel_over_juistheid_opgave`), lid 3 (`kamer_heeft_gelegenheid_gesteld_opgave_aan_te_vullen_of_te_wijzigen`, `terbeschikkingstelling_van_opgave_nodig`).

### Bevinding van de Kamer, die steunt op een register

Het oordeel blijft bij de Kamer. Het register levert waarmee de Kamer de opgave vergelijkt.

- **Hrb 5 lid 2 onder c** (`opgave_strijdig_met_reeds_opgenomen_gegevens`). Vergelijkt met het handelsregister zelf. De Kamer houdt dat register; een andere organisatie is er niet bij betrokken.
- **Hrb 5 lid 2 onder d** (`opgave_strijdig_met_gegevens_uit_ander_basisregister`). Vergelijkt met een ander basisregister. Voor persoonsgegevens is dat de BRP (Hrb 43, Wet BRP 1.7); de NvT bij art. 5 noemt bij een afwijkende persoonsnaam de gemeentelijke basisadministratie leidend, de voorganger van de BRP. Voor een adres is dat de BAG (Wet BAG 35); daar geeft de NvT geen voorbeeld van. De BRP en de BAG zijn registers van andere organisaties; de grondslag staat hierboven.

### Aanlevering door wie de opgave doet

- **Hrb 35**: `telefoonnummer_vestiging`, `e_mailadres_vestiging`, `internetadres_vestiging`, `korte_aanduiding_uitgeoefende_activiteiten_vestiging`. Geen register in de corpus kent deze gegevens.

### Register: het handelsregister

- **Hrw 11 lid 2** (`heeft_meerdere_vestigingen`) en **Hrw 14 lid 2** (`rechtspersoon_heeft_meerdere_vestigingen`). Het aantal vestigingen staat in het handelsregister. Afwezig betekent hier: geen andere vestiging ingeschreven. Bij een eerste inschrijving is er nog niets ingeschreven; dan komt het gegeven uit de opgave.
- **Hrw 14 lid 1** (`aan_rechtspersoon_behoort_onderneming_toe`). Staat in het handelsregister als de rechtspersoon al is ingeschreven. Hangt samen met Hrw 6, dat nog bij de jurist ligt (zie `02-scope-bepaling`, "Nader bekijken").

### Andere organisatie, bron nog onbekend

- **Hrb 4 lid 1** (`onderzoek_naar_gelijkwaardige_eisen_reeds_verricht_in_nl_eu_of_eer`, `uit_eerder_onderzoek_blijkt_dat_opgave_aan_eisen_voldoet`). Het onderzoek is gedaan in Nederland of in een andere lidstaat van de EU of de EER. Welke organisatie en welke bron dat zijn, zegt de tekst niet. De Kamer kan bij een onderzoek nadere bewijsstukken vragen (Hrb 4 lid 2); of eerder onderzoek zo wordt aangetoond, zegt de tekst niet.

### Afgeleid, met een bron buiten de corpus

- **Hrb 3 lid 3** (`plicht_tot_neerlegging_op_grond_van_richtlijn_68_151_eeg`). Hangt af van de rechtsvorm, die in het handelsregister staat, en van richtlijn 68/151/EEG in de versie die volgens Hrb 3 lid 4 geldt. De richtlijn zit niet in de corpus; het model heeft hiervoor een aanvaard untranslatable.

### Feit over de Kamer zelf

- **Hrb 3 lid 3** (`kamer_draagt_zorg_voor_elektronische_uitwisseling_op_grond_van_dienstenwet`, `kamer_draagt_zorg_voor_elektronische_uitwisseling_op_grond_van_artikel_19_wet`). Aangeleverd feit, besluit van het team van 8 december 2026. Geen koppeling.

## Wat de toetsvragen opleveren

- **Vragen we iets wat een register al heeft?** Het post- en bezoekadres uit Hrw 11 lid 1 onder c staat ook in de BAG, en Wet BAG 35 verplicht de Kamer dat authentieke gegeven te gebruiken. Het model neemt het adres nu niet als invoer; scenario 2 (verhuisbericht) en scenario 6 (afwijking van een basisregister) raken het wel. Gewicht: *gat*.
- **Komt elk gegeven van wie het mag leveren?** Voor de BRP en de BAG is er een grondslag. Voor het eerdere onderzoek in een andere lidstaat (Hrb 4 lid 1) is de bron onbekend. Gewicht: *rechtsvraag*.

## Hoe een koppeling in het model komt

Nog niet uitgevoerd; eerst beslist het team per koppeling.

- Een invoer uit een register wordt een `input` met een `source` zonder `regulation` (een externe bron) in plaats van een parameter.
- In een scenario staat het register als datatabel: `Given the following "<bron>" data with key "<sleutel>":`.
- Het omleggen van een invoer van parameter naar register is een experiment met dezelfde scenario's: verandert de uitkomst, wordt iets afwezig in plaats van onbekend, moet wie de opgave doet minder aanleveren?

## Open punten

- Komen het aantal vestigingen en de rechtspersoon met of zonder onderneming uit het handelsregister, of uit de opgave? Beslist: team.
- Neemt het model het adres als invoer, met de BAG als bron (Wet BAG 35)? Beslist: team.
- Welke organisatie en bron horen bij eerder onderzoek in een andere lidstaat (Hrb 4 lid 1), en is er een grondslag? Beslist: jurist.
- Hoe gaat het model om met de neerleggingsplicht uit richtlijn 68/151/EEG? Beslist: team, met de jurist over de dynamische verwijzing in Hrb 3 lid 4.
- Hrw 6: aangeleverd feit of gegeven uit het handelsregister? Ligt bij de jurist (`02-scope-bepaling`).
