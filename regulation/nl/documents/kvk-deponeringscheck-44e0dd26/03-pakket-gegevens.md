# Data-koppelingen (10-12-2026)

Dit werkdocument gaat na waar elke invoer van de modellen vandaan komt: van de rechtspersoon zelf, uit het handelsregister, uit ander regelwerk of van een andere organisatie. Het volgt op `02-pakket-afbakening`; het voorstel voor de afbakening daar is het uitgangspunt.

## Werkwijze

1. Elke invoer van BW 2:394, 2:395a en 2:398 die binnen het voorstel voor de afbakening valt, krijgt één eindpunt:
   - **Opgave**: de rechtspersoon levert het gegeven zelf.
   - **Register**: het handelsregister. Daar kan "geen waarde" een feit zijn (afwezig) in plaats van onbekend.
   - **Ander regelwerk**: een andere regeling bepaalt de waarde (`source.regulation`).
   - **Andere organisatie**: een gegeven van een ander orgaan. Dat mag alleen met een grondslag.
2. Per invoer: de bron, wat afwezigheid betekent, en wie beslist.
3. Twee toetsvragen: komt het gegeven van wie het mag leveren, met grondslag? Vragen we iets wat een register al heeft?

De namen komen uit het regelwerk op de branch (BW Boek 2 versie 2026-07-01, stand: commit `09029d9be6c`). Art. 2:396 en 2:397 hebben nog geen model; hun invoer zal op die van art. 2:395a lijken en staat hier nog niet. Een rekendatum is nog niet gekozen.

## Anders dan bij een besluit van een bestuursorgaan

- Er is geen bestuursorgaan dat de gegevens gebruikt om te beschikken. De rechtspersoon rekent voor zichzelf; de ondernemer logt in namens de bv.
- De gegevens gaan over een rechtspersoon. Bij een bv met één werknemer of één bestuurder kunnen cijfers toch tot een persoon te herleiden zijn. Of dat hier speelt, is niet onderzocht.
- De gedeponeerde stukken zijn openbaar. De memorie van toelichting (Kamerstukken II 2014/15, 34 176, nr. 3): "In het Nederlandse systeem worden financiële gegevens openbaar nadat zij zijn gedeponeerd bij het handelsregister. Eenieder kan deze gegevens tegen betaling inzien."
- Of KVK de gedeponeerde gegevens mag leveren om de check vooraf in te vullen, en via welke koppeling, is een open vraag uit de use case.

## Per invoer

### Opgave door de rechtspersoon

- **BW 2:395a lid 1, het lopende boekjaar**: `activa_huidige_balansdatum`, `netto_omzet_huidig_boekjaar`, `gemiddeld_aantal_werknemers_huidig_boekjaar`. De jaarrekening over dit boekjaar is nog niet gedeponeerd; geen register heeft deze cijfers.
- **BW 2:395a lid 1, het vorige boekjaar, voor zover niet gedeponeerd**: `netto_omzet_vorig_boekjaar`, `gemiddeld_aantal_werknemers_vorig_boekjaar`. Een micro-rechtspersoon deponeert alleen de beperkte balans (art. 2:395a lid 8); de omzet staat dan niet in het handelsregister.
- **BW 2:394**: `einde_boekjaar`, `einde_termijn_opmaken`, `jaarrekening_is_vastgesteld`, `datum_vaststelling`. De vaststelling is een besluit van de algemene vergadering; alleen de rechtspersoon weet of en wanneer dat is genomen, tot de deponering.
- **BW 2:398 lid 2**: `algemene_vergadering_heeft_anders_besloten_artikel_395a` (en de varianten voor 396 en 397), `datum_besluit_algemene_vergadering`, `begin_boekjaar`. Niet opgegeven is voor de engine onbekend en geen "nee": zonder opgave geeft art. 2:398 lid 2 geen uitkomst (`02-pakket-afbakening`, bevinding 12). De check vraagt dit dus altijd.

### Register: het handelsregister

- **Balanstotaal van het vorige boekjaar** (`activa_vorige_balansdatum`). Staat in de gedeponeerde jaarrekening van het vorige boekjaar. Afwezig betekent: over dat boekjaar is niets gedeponeerd. Dat is zelf een feit: een eerste boekjaar, of een deponering die nog niet is gedaan.
- **De klasse van het vorige boekjaar** (`was_micro_rechtspersoon_vorige_balansdatum`). Het handelsregister kent mogelijk de klasse waarin is gedeponeerd. Die kan afwijken van de klasse die gold: de algemene vergadering kan de vrijstellingen hebben uitgesloten (art. 2:398 lid 2), en de use case noemt dat ondernemers mogelijk in een te hoge klasse deponeren. Zie de toetsvragen.
- **De rechtsvorm** (`is_naamloze_vennootschap`, `is_stichting_of_vereniging_als_bedoeld_in_artikel_360_lid_3`). Staat in het handelsregister.
- **Het eerste boekjaar** (`boekjaar_volgnummer`, `balansdatum_eerste_boekjaar`). De datum van oprichting staat in het handelsregister. Of het boekjaar er ook staat, is niet nagezocht.
- **De sleutel.** Het model van art. 394 gebruikt `kvk_nummer`, dat van art. 398 `rsin`. Het model van art. 395a heeft geen sleutel.

### Ander regelwerk

- **BW 2:394 lid 1** (`voorgeschreven_wijze_van_deponering`). Het model leest de uitkomst `wijze_van_deponering` uit de Handelsregisterwet 2007. Die wet heeft op deze branch geen model; de invoer blijft dus onbekend.
- **BW 2:394 lid 8** (onder meer `effecten_toegelaten_tot_gereglementeerde_markt`, `jaarrekening_toegezonden_aan_afm`). Leest uit de Wet op het financieel toezicht. Valt in het voorstel voor de afbakening onder "Uit".
- **BW 2:398 lid 6 en 7** (`is_participatieonderneming`, `is_kredietinstelling`, `is_instelling_als_bedoeld_in_artikel_2_lid_5`, `is_verzekeringsonderneming`). Leest uit drie EU-richtlijnen die niet in de corpus staan (`02-pakket-afbakening`, bevinding 7). Het voorstel daar: een aangeleverd feit.

### Feit dat de check vraagt en waarna zij stopt

- **Groep** (`past_artikel_408_toe` en de zes invoeren met de cijfers van groepsmaatschappijen). Het voorstel in `02-pakket-afbakening`: de rechtspersoon geeft op of zij tot een groep hoort; bij ja geeft de check geen klasse. De groepscijfers worden dan niet gevraagd.
- **Uitgesloten rechtspersonen** (`is_beleggingsmaatschappij_of_icbe`, `heeft_effecten_toegelaten_tot_handel_op_gereglementeerde_markt`, `artikel_401_lid_1_geldt`). Idem: opgave, en bij ja geen klasse.

### Niet nodig binnen het voorstel voor de afbakening

- **BW 2:394 lid 2 tweede volzin en lid 4 tot en met 7**: gerechtelijke vernietiging, taal, terinzagelegging, ontheffing, bewaartermijn, belanghebbende. Het model heeft hier twaalf parameters voor. De check gebruikt ze niet; ze blijven in het model staan.
- **BW 2:395a lid 7** (`past_fiscale_grondslagen_toe`, `past_alle_toepasselijke_fiscale_grondslagen_toe`). Gaat over waardering en raakt de klasse en de deponering niet.

## Wat de toetsvragen opleveren

- **Vragen we iets wat een register al heeft?** Het balanstotaal van het vorige boekjaar en de rechtsvorm staan in het handelsregister; in het model zijn het parameters. Gewicht: *gat*.
- **Zegt het register wat de wet vraagt?** De wet vraagt of de rechtspersoon op de vorige balansdatum aan de vereisten voldeed. Het register zegt hooguit in welke klasse is gedeponeerd. Wie de klasse uit het register overneemt, neemt een keuze van de rechtspersoon over als uitkomst van de wet. Het model rekent `voldoet_aan_vereisten_vorige_balansdatum` zelf uit de cijfers; de status van het jaar daarvoor (`was_micro_rechtspersoon_vorige_balansdatum`) blijft een aangeleverd feit. Gewicht: *rechtsvraag*, hangt samen met bevinding 2 in `02-pakket-afbakening`.
- **Komt elk gegeven van wie het mag leveren?** Opgave door de rechtspersoon over zichzelf vraagt geen grondslag. Voor levering uit het handelsregister aan de check is de grondslag en de koppeling een vraag aan KVK.
- **Het boekjaar en de rekendatum.** De cijfers horen bij een boekjaar; het handelsregister levert de stand van het moment van opvragen. Een rij uit het register hoort daarom het boekjaar en het moment van opvragen te noemen.

## Hoe een koppeling in het model komt

Nog niet uitgevoerd; eerst beslist het team per koppeling.

- Een invoer uit het handelsregister wordt een `input` met een `source` zonder `regulation` in plaats van een parameter.
- In een scenario staat het register als datatabel met een sleutel.
- In het kandidaten-traject stelt PDR 04 (status Voorgesteld) voor dat de digitale assistent de gegevens ophaalt en met herkomst aanlevert. Of dat hier ook geldt, vraagt een eigen besluit.
- Scenario's draaien nu alleen lokaal, op een kopie van de wet met drie artikelen: BW Boek 2 is te groot voor de engine (`02-pakket-afbakening`, bevinding 8; `05-testbaan-scenarios-en-mutatietest`).

## Open punten

- Welke velden heeft KVK per klasse uit de gedeponeerde jaarrekening (XBRL), staat de klasse van deponering erin, en via welke koppeling zijn ze op te vragen? Vraag aan KVK, uit de use case.
- Komt het balanstotaal van het vorige boekjaar uit het handelsregister of uit de opgave? Beslist: team.
- Mag de klasse van deponering gelden als de status van het vorige boekjaar? Beslist: jurist.
- Eén sleutel voor de drie modellen: `kvk_nummer` of `rsin`? Beslist: team.
- Staat het boekjaar van een rechtspersoon in het handelsregister? Nog na te zoeken.
- De invoer van art. 2:396 en 2:397, zodra die een model hebben.
