Feature: Loonkostenvoordeel per categorie (Wtl 2026)
  De drie categorieën van het loonkostenvoordeel die het Financieel CV kan
  tonen: arbeidsgehandicapte werknemer (artikel 2.6, € 3,05 per uur, max
  € 6.000, drie jaar), banenafspraak (artikel 2.10, € 1,01 per uur, max
  € 2.000) en herplaatsen (artikel 2.14, € 3,05 per uur, max € 6.000, één
  jaar). De peildatum is 1 juli 2026; de parameterblokken volgen die van de
  banenafspraak-scenario's, met alleen de feiten omgezet die de categorie
  bepalen.

  # 1664 uur x € 3,05 = € 5.075,20; onder het maximum van € 6.000 (artikel 2.9).
  Scenario: Arbeidsgehandicapte werknemer (2.6), € 3,05 per verloond uur (uitkomst heeft_recht_op_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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

  # 1664 uur x € 3,05 = € 5.075,20; onder het maximum van € 6.000 (artikel 2.9).
  Scenario: Arbeidsgehandicapte werknemer (2.6), € 3,05 per verloond uur (uitkomst categorie_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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
    And output "categorie_lkv" equals "arbeidsgehandicapte_werknemer"

  # 1664 uur x € 3,05 = € 5.075,20; onder het maximum van € 6.000 (artikel 2.9).
  Scenario: Arbeidsgehandicapte werknemer (2.6), € 3,05 per verloond uur (uitkomst tegemoetkoming_arbeidsgehandicapte_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "tegemoetkoming_arbeidsgehandicapte_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "tegemoetkoming_arbeidsgehandicapte_eurocent" equals 507520

  # 1664 uur x € 3,05 = € 5.075,20; onder het maximum van € 6.000 (artikel 2.9).
  Scenario: Arbeidsgehandicapte werknemer (2.6), € 3,05 per verloond uur (uitkomst tegemoetkoming_banenafspraak_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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
    And output "tegemoetkoming_banenafspraak_eurocent" equals 0

  # 1664 uur x € 3,05 = € 5.075,20; onder het maximum van € 6.000 (artikel 2.9).
  Scenario: Arbeidsgehandicapte werknemer (2.6), € 3,05 per verloond uur (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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
    And output "hoogte_lkv_per_jaar_eurocent" equals 507520

  # 2080 uur x € 3,05 = € 6.344,00, dus ten hoogste € 6.000 (artikel 2.9).
  Scenario: Arbeidsgehandicapte werknemer, het maximum van € 6.000 per jaar bindt (uitkomst heeft_recht_op_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren | 2080 |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 2080 |
      | verloonde_uren_voorwaarden_2_10 | 2080 |
      | verloonde_uren_voorwaarden_2_14 | 2080 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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

  # 2080 uur x € 3,05 = € 6.344,00, dus ten hoogste € 6.000 (artikel 2.9).
  Scenario: Arbeidsgehandicapte werknemer, het maximum van € 6.000 per jaar bindt (uitkomst categorie_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren | 2080 |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 2080 |
      | verloonde_uren_voorwaarden_2_10 | 2080 |
      | verloonde_uren_voorwaarden_2_14 | 2080 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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
    And output "categorie_lkv" equals "arbeidsgehandicapte_werknemer"

  # 2080 uur x € 3,05 = € 6.344,00, dus ten hoogste € 6.000 (artikel 2.9).
  Scenario: Arbeidsgehandicapte werknemer, het maximum van € 6.000 per jaar bindt (uitkomst tegemoetkoming_arbeidsgehandicapte_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren | 2080 |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 2080 |
      | verloonde_uren_voorwaarden_2_10 | 2080 |
      | verloonde_uren_voorwaarden_2_14 | 2080 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "tegemoetkoming_arbeidsgehandicapte_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "tegemoetkoming_arbeidsgehandicapte_eurocent" equals 600000

  # 2080 uur x € 3,05 = € 6.344,00, dus ten hoogste € 6.000 (artikel 2.9).
  Scenario: Arbeidsgehandicapte werknemer, het maximum van € 6.000 per jaar bindt (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren | 2080 |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 2080 |
      | verloonde_uren_voorwaarden_2_10 | 2080 |
      | verloonde_uren_voorwaarden_2_14 | 2080 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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
    And output "hoogte_lkv_per_jaar_eurocent" equals 600000

  # Eerste dienstbetrekking op 1 januari 2023; drie jaar zijn op 1 juli 2026 verstreken.
  Scenario: Arbeidsgehandicapte werknemer na drie jaar (2.8): geen loonkostenvoordeel meer (uitkomst periode_2_8_is_verstreken)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2023-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "periode_2_8_is_verstreken" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "periode_2_8_is_verstreken" is true

  # Eerste dienstbetrekking op 1 januari 2023; drie jaar zijn op 1 juli 2026 verstreken.
  Scenario: Arbeidsgehandicapte werknemer na drie jaar (2.8): geen loonkostenvoordeel meer (uitkomst heeft_recht_op_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2023-01-01 |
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
    And output "heeft_recht_op_lkv" is false

  # Eerste dienstbetrekking op 1 januari 2023; drie jaar zijn op 1 juli 2026 verstreken.
  Scenario: Arbeidsgehandicapte werknemer na drie jaar (2.8): geen loonkostenvoordeel meer (uitkomst categorie_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2023-01-01 |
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
    And output "categorie_lkv" equals "geen"

  # Eerste dienstbetrekking op 1 januari 2023; drie jaar zijn op 1 juli 2026 verstreken.
  Scenario: Arbeidsgehandicapte werknemer na drie jaar (2.8): geen loonkostenvoordeel meer (uitkomst tegemoetkoming_arbeidsgehandicapte_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2023-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "tegemoetkoming_arbeidsgehandicapte_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "tegemoetkoming_arbeidsgehandicapte_eurocent" equals 0

  # Eerste dienstbetrekking op 1 januari 2023; drie jaar zijn op 1 juli 2026 verstreken.
  Scenario: Arbeidsgehandicapte werknemer na drie jaar (2.8): geen loonkostenvoordeel meer (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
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
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2023-01-01 |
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
    And output "hoogte_lkv_per_jaar_eurocent" equals 0

  # Hervatting met WIA-recht, doelgroepverklaring 2.15, aanvraagtermijn van 2.16 (één jaar) loopt nog.
  # De periode van 2.16 begint op 1 maart 2026. In kalenderjaar 2026 vallen
  # daarbinnen de maanden maart t/m december: 10 van de 12 maanden. Bij
  # 1664 uur per jaar is dat 1664 × 10/12 = 1386,67, afgerond 1387 verloonde
  # uren (verloonde_uren_voorwaarden_2_14 telt alleen de uren binnen de
  # periode, art. 2.16 lid 2). 1387 × € 3,05 = € 4.230,35, onder het maximum
  # van € 6.000 (art. 2.17). Gecorrigeerd 25 oktober 2026: stond op 1664 uur
  # (vol jaar) en € 5.075,20.
  Scenario: Herplaatsen arbeidsgehandicapte werknemer (2.14), € 3,05 per verloond uur (uitkomst heeft_recht_op_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie | true |
      | heeft_of_krijgt_wia_recht_bij_hervatting | true |
      | heeft_geldige_doelgroepverklaring_2_15 | true |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | 2026-03-01 |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1387 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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

  # Hervatting met WIA-recht, doelgroepverklaring 2.15, aanvraagtermijn van 2.16 (één jaar) loopt nog.
  # De periode van 2.16 begint op 1 maart 2026. In kalenderjaar 2026 vallen
  # daarbinnen de maanden maart t/m december: 10 van de 12 maanden. Bij
  # 1664 uur per jaar is dat 1664 × 10/12 = 1386,67, afgerond 1387 verloonde
  # uren (verloonde_uren_voorwaarden_2_14 telt alleen de uren binnen de
  # periode, art. 2.16 lid 2). 1387 × € 3,05 = € 4.230,35, onder het maximum
  # van € 6.000 (art. 2.17). Gecorrigeerd 25 oktober 2026: stond op 1664 uur
  # (vol jaar) en € 5.075,20.
  Scenario: Herplaatsen arbeidsgehandicapte werknemer (2.14), € 3,05 per verloond uur (uitkomst is_herplaatsen_arbeidsgehandicapte)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie | true |
      | heeft_of_krijgt_wia_recht_bij_hervatting | true |
      | heeft_geldige_doelgroepverklaring_2_15 | true |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | 2026-03-01 |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1387 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_herplaatsen_arbeidsgehandicapte" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "is_herplaatsen_arbeidsgehandicapte" is true

  # Hervatting met WIA-recht, doelgroepverklaring 2.15, aanvraagtermijn van 2.16 (één jaar) loopt nog.
  # De periode van 2.16 begint op 1 maart 2026. In kalenderjaar 2026 vallen
  # daarbinnen de maanden maart t/m december: 10 van de 12 maanden. Bij
  # 1664 uur per jaar is dat 1664 × 10/12 = 1386,67, afgerond 1387 verloonde
  # uren (verloonde_uren_voorwaarden_2_14 telt alleen de uren binnen de
  # periode, art. 2.16 lid 2). 1387 × € 3,05 = € 4.230,35, onder het maximum
  # van € 6.000 (art. 2.17). Gecorrigeerd 25 oktober 2026: stond op 1664 uur
  # (vol jaar) en € 5.075,20.
  Scenario: Herplaatsen arbeidsgehandicapte werknemer (2.14), € 3,05 per verloond uur (uitkomst categorie_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie | true |
      | heeft_of_krijgt_wia_recht_bij_hervatting | true |
      | heeft_geldige_doelgroepverklaring_2_15 | true |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | 2026-03-01 |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1387 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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
    And output "categorie_lkv" equals "herplaatsen_arbeidsgehandicapte"

  # Hervatting met WIA-recht, doelgroepverklaring 2.15, aanvraagtermijn van 2.16 (één jaar) loopt nog.
  # De periode van 2.16 begint op 1 maart 2026. In kalenderjaar 2026 vallen
  # daarbinnen de maanden maart t/m december: 10 van de 12 maanden. Bij
  # 1664 uur per jaar is dat 1664 × 10/12 = 1386,67, afgerond 1387 verloonde
  # uren (verloonde_uren_voorwaarden_2_14 telt alleen de uren binnen de
  # periode, art. 2.16 lid 2). 1387 × € 3,05 = € 4.230,35, onder het maximum
  # van € 6.000 (art. 2.17). Gecorrigeerd 25 oktober 2026: stond op 1664 uur
  # (vol jaar) en € 5.075,20.
  Scenario: Herplaatsen arbeidsgehandicapte werknemer (2.14), € 3,05 per verloond uur (uitkomst tegemoetkoming_herplaatsen_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie | true |
      | heeft_of_krijgt_wia_recht_bij_hervatting | true |
      | heeft_geldige_doelgroepverklaring_2_15 | true |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | 2026-03-01 |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1387 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "tegemoetkoming_herplaatsen_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "tegemoetkoming_herplaatsen_eurocent" equals 423035

  # Hervatting met WIA-recht, doelgroepverklaring 2.15, aanvraagtermijn van 2.16 (één jaar) loopt nog.
  # De periode van 2.16 begint op 1 maart 2026. In kalenderjaar 2026 vallen
  # daarbinnen de maanden maart t/m december: 10 van de 12 maanden. Bij
  # 1664 uur per jaar is dat 1664 × 10/12 = 1386,67, afgerond 1387 verloonde
  # uren (verloonde_uren_voorwaarden_2_14 telt alleen de uren binnen de
  # periode, art. 2.16 lid 2). 1387 × € 3,05 = € 4.230,35, onder het maximum
  # van € 6.000 (art. 2.17). Gecorrigeerd 25 oktober 2026: stond op 1664 uur
  # (vol jaar) en € 5.075,20.
  Scenario: Herplaatsen arbeidsgehandicapte werknemer (2.14), € 3,05 per verloond uur (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie | true |
      | heeft_of_krijgt_wia_recht_bij_hervatting | true |
      | heeft_geldige_doelgroepverklaring_2_15 | true |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | 2026-03-01 |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1387 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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
    And output "hoogte_lkv_per_jaar_eurocent" equals 423035

  # Termijn aangevangen 1 mei 2025; één jaar is op 1 juli 2026 verstreken.
  Scenario: Herplaatsen: aanvraagtermijn van 2.16 verstreken, geen loonkostenvoordeel (uitkomst periode_2_16_is_verstreken)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie | true |
      | heeft_of_krijgt_wia_recht_bij_hervatting | true |
      | heeft_geldige_doelgroepverklaring_2_15 | true |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | 2025-05-01 |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "periode_2_16_is_verstreken" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "periode_2_16_is_verstreken" is true

  # Termijn aangevangen 1 mei 2025; één jaar is op 1 juli 2026 verstreken.
  Scenario: Herplaatsen: aanvraagtermijn van 2.16 verstreken, geen loonkostenvoordeel (uitkomst is_herplaatsen_arbeidsgehandicapte)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie | true |
      | heeft_of_krijgt_wia_recht_bij_hervatting | true |
      | heeft_geldige_doelgroepverklaring_2_15 | true |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | 2025-05-01 |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_herplaatsen_arbeidsgehandicapte" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "is_herplaatsen_arbeidsgehandicapte" is false

  # Termijn aangevangen 1 mei 2025; één jaar is op 1 juli 2026 verstreken.
  Scenario: Herplaatsen: aanvraagtermijn van 2.16 verstreken, geen loonkostenvoordeel (uitkomst heeft_recht_op_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie | true |
      | heeft_of_krijgt_wia_recht_bij_hervatting | true |
      | heeft_geldige_doelgroepverklaring_2_15 | true |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | 2025-05-01 |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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
    And output "heeft_recht_op_lkv" is false

  # Termijn aangevangen 1 mei 2025; één jaar is op 1 juli 2026 verstreken.
  Scenario: Herplaatsen: aanvraagtermijn van 2.16 verstreken, geen loonkostenvoordeel (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990501 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang                         | false      |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7                    | false      |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie | true |
      | heeft_of_krijgt_wia_recht_bij_hervatting | true |
      | heeft_geldige_doelgroepverklaring_2_15 | true |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | 2025-05-01 |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt               | false      |
      | heeft_loonaangifte_verzoek_ingediend                     | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verloonde_uren_voorwaarden_2_6 | 1664 |
      | verloonde_uren_voorwaarden_2_10 | 1664 |
      | verloonde_uren_voorwaarden_2_14 | 1664 |
      | verricht_wsw_arbeid_artikel_2_zonder_terbeschikkingstelling | false |
      | periode_2_12_is_verstreken | false |
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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
    And output "hoogte_lkv_per_jaar_eurocent" equals 0

  # Koens banenafspraak-feiten plus WIA-recht in de maand vóór aanvang en een doelgroepverklaring 2.7.
  Scenario: Samenloop banenafspraak en arbeidsgehandicapte: de hoogste tegemoetkoming telt (4.1 lid 3) (uitkomst heeft_recht_op_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990502 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie                    | false      |
      | heeft_of_krijgt_wia_recht_bij_hervatting                 | false      |
      | heeft_geldige_doelgroepverklaring_2_15                   | false      |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | null |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | true |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | true |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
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
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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

  # Koens banenafspraak-feiten plus WIA-recht in de maand vóór aanvang en een doelgroepverklaring 2.7.
  Scenario: Samenloop banenafspraak en arbeidsgehandicapte: de hoogste tegemoetkoming telt (4.1 lid 3) (uitkomst tegemoetkoming_banenafspraak_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990502 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie                    | false      |
      | heeft_of_krijgt_wia_recht_bij_hervatting                 | false      |
      | heeft_geldige_doelgroepverklaring_2_15                   | false      |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | null |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | true |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | true |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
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
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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

  # Koens banenafspraak-feiten plus WIA-recht in de maand vóór aanvang en een doelgroepverklaring 2.7.
  Scenario: Samenloop banenafspraak en arbeidsgehandicapte: de hoogste tegemoetkoming telt (4.1 lid 3) (uitkomst tegemoetkoming_arbeidsgehandicapte_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990502 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie                    | false      |
      | heeft_of_krijgt_wia_recht_bij_hervatting                 | false      |
      | heeft_geldige_doelgroepverklaring_2_15                   | false      |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | null |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | true |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | true |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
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
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "tegemoetkoming_arbeidsgehandicapte_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "tegemoetkoming_arbeidsgehandicapte_eurocent" equals 507520

  # Koens banenafspraak-feiten plus WIA-recht in de maand vóór aanvang en een doelgroepverklaring 2.7.
  Scenario: Samenloop banenafspraak en arbeidsgehandicapte: de hoogste tegemoetkoming telt (4.1 lid 3) (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990502 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie                    | false      |
      | heeft_of_krijgt_wia_recht_bij_hervatting                 | false      |
      | heeft_geldige_doelgroepverklaring_2_15                   | false      |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | null |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | true |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | true |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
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
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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
    And output "hoogte_lkv_per_jaar_eurocent" equals 507520

  # Koens banenafspraak-feiten plus WIA-recht in de maand vóór aanvang en een doelgroepverklaring 2.7.
  Scenario: Samenloop banenafspraak en arbeidsgehandicapte: de hoogste tegemoetkoming telt (4.1 lid 3) (uitkomst categorie_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990502 |
      | verloonde_uren                                           | 1664       |
      | had_wia_recht_maand_voor_aanvang | true |
      | was_rea_arbeidsgehandicapte_voor_2006                    | false      |
      | was_in_dienst_bij_werkgever_binnen_zes_maanden           | false      |
      | heeft_geldige_doelgroepverklaring_2_7 | true |
      | valt_onder_uitzondering_lid_2                            | false      |
      | is_wsw_of_beschut_werk_dienstbetrekking                  | false      |
      | hervat_eigen_arbeid_of_andere_functie                    | false      |
      | heeft_of_krijgt_wia_recht_bij_hervatting                 | false      |
      | heeft_geldige_doelgroepverklaring_2_15                   | false      |
      | datum_aanvang_aanvraagtermijn_doelgroepverklaring_2_15 | null |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | is_pwet_toegeleid_of_lks_lid_2 | true |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | true |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2025-11-03 |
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
      | datum_aanvang_eerste_dienstbetrekking_2_6 | 2026-01-01 |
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
    And output "categorie_lkv" equals "arbeidsgehandicapte_werknemer"
