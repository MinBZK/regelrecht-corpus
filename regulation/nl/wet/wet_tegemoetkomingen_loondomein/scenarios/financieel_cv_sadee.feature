Feature: Financieel CV, werkgever-perspectief, casus Sadee
  Als werkgever (MKB)
  Wil ik weten welke financiële voordelen ik krijg als ik Sadee aanneem
  Zodat ik een onderbouwd besluit kan nemen over het dienstverband

  # Verticale slice door de zeven outputs van het Financieel CV voor één
  # werknemerprofiel. Doel: aan jurist + UWV-uitvoerder + ondernemer
  # concreet tonen wat regelrecht uitrekent én wat het laat zien als
  # "niet van toepassing" of "via andere regelgeving".
  #
  # Werknemerprofiel — Sadee
  #   - 30 jaar op de peildatum 2026-07-01 (geboren 1996-05-15)
  #   - In dienst per 1 januari 2024
  #   - Wajong-uitkering, doelgroep banenafspraak
  #   - Geschatte loonwaarde 70% van WML (arbeidsprestatie < minimumloon)
  #   - Loondispensatie (Wajong 2:20): de werkgever betaalt de
  #     gerechtvaardigde beloning van €10,50 per uur, 70% van de
  #     gebruikelijke beloning van €15,00 (WML 1-7-2026: €14,99)
  #   - 32 uur per week × 52 weken = 1664 verloonde uren,
  #     jaarloon €17.472 (1.747.200 eurocent)
  #   (Rechtgezet 2026-10-25: stond op €14,50 per uur, onder het WML en
  #   strijdig met de beloningen in het Wajong-scenario; geen scenariowaarde
  #   gebruikte dat uurloon of jaarloon.)
  #
  # Peildatum 2026-07-01. De engine pakt per wet de laatst-geldende
  # versie (valid_from <= peildatum); de machine_readable hangt sinds de
  # her-hang op v0.5.4 op de 2026-07-01-versies, dus die peildatum laadt
  # precies de wetsversies die wij hebben gemodelleerd.
  #
  # KANTTEKENING voor de jurist: de versie-drift uit de juristvalidatie
  # is verwerkt. In Wtl artikel 2.1 is per 2026 het loonkostenvoordeel
  # OUDERE WERKNEMER vervallen; de lijst telt nog drie categorieen
  # (a arbeidsgehandicapte, b banenafspraak, c herplaatsen
  # arbeidsgehandicapte). Herplaatsen is dus niet geschrapt maar
  # opgeschoven van d naar c. De LKS-doelgroep is uitgebreid met
  # Pwet 10d lid 2 onderdeel c (leer-werktraject zonder
  # startkwalificatie).
  #
  # Niet in deze slice:
  #   - Wajong-voorzieningen a en b van art. 2:22 lid 2 (vervoer,
  #     intermediaire activiteiten) en de leefomstandigheden-voorziening
  #     van lid 3. Onderdelen c en d — werkplekaanpassing en jobcoaching,
  #     de tegenhanger van WIA art. 35 — zijn gemodelleerd; de scenario's
  #     staan in het Wajong-bestand.

  # Een Wajonger valt onder de categorie BANENAFSPRAAK, niet onder
  # arbeidsgehandicapte werknemer. Dat laatste stond hier eerder wel, en gaf
  # Sadee 5.075,20 euro per jaar in plaats van 1.680,64 — een verschil van
  # 3.394,56. Gecorrigeerd na de reviewsessie; zie de opmerking bij de
  # categorie-parameters hieronder.
  #
  # is_oudere_werknemer is weggelaten: die categorie is per 2026 vervallen en
  # de wet van 2026 kent de parameter niet meer.
  #
  # is_arbeidsgehandicapte_werknemer en is_herplaatsen_arbeidsgehandicapte
  # staan NIET in de tabel: sinds de verwijzingen worden gevolgd leidt artikel
  # 2.1 die zelf af uit 2.6 en 2.14, via een intra-law source. Ze zijn geen
  # invoer meer maar een uitkomst, en dat is precies het antwoord op de
  # bijvraag uit de vervolgsessie-agenda ("is_arbeidsgehandicapte_werknemer is
  # bij ons een gewone parameter, geen afleiding"). Dat is het nu wel.
  #
  # Bevestigd van de andere kant: J. Hoor1 (SZW) zette deze parameter op
  # 2026-08-20 in de editor van true naar false. Een Wajonger is geen
  # arbeidsgehandicapte werknemer in de zin van artikel 2.1; de categorie is
  # banenafspraak. Sadees LKV gaat daarmee van 507.520 naar 168.064 eurocent.
  #
  # De asymmetrie is hier het punt: is_doelgroep_banenafspraak is WEL belegd —
  # het komt via een source uit Wfsv artikel 38b, met de toelichting dat dat de
  # ene bron van waarheid is, gedeeld met de no-riskpolis. De categorieen
  # arbeidsgehandicapt en herplaatsen zijn daarentegen kale parameters zonder
  # bron. Juist daar ging het mis.
  # Het doelgroepregister komt niet meer als losse parameter binnen: de
  # engine leidt het af via Wfsv artikel 38b. Sadee komt daar binnen op
  # grond van lid 1 onderdeel c — recht op arbeidsondersteuning Wajong,
  # zonder de uitsluiting 'duurzaam geen mogelijkheden'. Alle andere
  # gronden staan uit. Sadee is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (gecorrigeerd 25 oktober
  # 2026); dat telt pas mee bij 'duurzaam geen mogelijkheden' en verandert
  # de uitkomst niet.

  # De categorie-indeling is niet langer een vinkje. Artikel 2.1 haalt
  # 'arbeidsgehandicapte werknemer' uit artikel 2.6 en 'herplaatsen' uit
  # artikel 2.14, precies zoals het de banenafspraak uit Wfsv 38b haalt.
  # Wat hieronder binnenkomt zijn de feiten die die artikelen nodig hebben.
  # Voor deze persona staan ze alle tien uit: geen uitkeringsverleden in de
  # maand vóór aanvang, geen hervatting bij dezelfde werkgever, en — de
  # harde eis — geen doelgroepverklaring voor categorie a of c.

  Scenario: Sadee krijgt LKV-banenafspraak, want Wajong valt in die categorie (uitkomst heeft_recht_op_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                      | 999990100  |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie                    | false      |
      | heeft_of_krijgt_wia_recht_bij_hervatting                 | false      |
      | heeft_geldige_doelgroepverklaring_2_15                   | false      |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | null |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | true       |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2024-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "heeft_recht_op_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "heeft_recht_op_lkv" is true

  Scenario: Sadee krijgt LKV-banenafspraak, want Wajong valt in die categorie (uitkomst categorie_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                      | 999990100  |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie                    | false      |
      | heeft_of_krijgt_wia_recht_bij_hervatting                 | false      |
      | heeft_geldige_doelgroepverklaring_2_15                   | false      |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | null |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | true       |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2024-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "categorie_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "categorie_lkv" equals "banenafspraak"

  Scenario: Sadee krijgt LKV-banenafspraak, want Wajong valt in die categorie (uitkomst tegemoetkoming_banenafspraak_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                      | 999990100  |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie                    | false      |
      | heeft_of_krijgt_wia_recht_bij_hervatting                 | false      |
      | heeft_geldige_doelgroepverklaring_2_15                   | false      |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | null |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | true       |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2024-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "tegemoetkoming_banenafspraak_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "tegemoetkoming_banenafspraak_eurocent" equals 168064

  Scenario: Sadee krijgt LKV-banenafspraak, want Wajong valt in die categorie (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                      | 999990100  |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie                    | false      |
      | heeft_of_krijgt_wia_recht_bij_hervatting                 | false      |
      | heeft_geldige_doelgroepverklaring_2_15                   | false      |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | null |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | true       |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2024-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "hoogte_lkv_per_jaar_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "hoogte_lkv_per_jaar_eurocent" equals 168064
