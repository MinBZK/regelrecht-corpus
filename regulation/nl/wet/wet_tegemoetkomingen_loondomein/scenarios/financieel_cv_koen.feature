Feature: Financieel CV, werknemer-perspectief, casus Koen
  Als werknemer (Pwet-doelgroep, banenafspraak)
  Wil ik weten welke voorzieningen en voordelen mijn nieuwe dienstverband
  meebrengt
  Zodat ik weet wat ik zelf kan aanvragen en welk financieel kader er
  voor mijn werkgever achter mijn dienstverband zit

  # Verticale slice door de Financieel CV vanuit werknemer-perspectief.
  # Sommige outputs zijn werkgever-voordelen (LKS, LKV) — die zijn voor
  # transparantie meegenomen: een werknemer mag weten wat de
  # gemeente/Belastingdienst aan zijn werkgever uitkeert om hem een
  # fatsoenlijk loon te kunnen geven.
  #
  # De engine-assertions zijn dezelfde als bij werkgever-perspectief.
  # Het persona-verschil zit in de presentatie-laag (brief-template),
  # die buiten scope is voor deze slice.
  #
  # Werknemerprofiel — Koen
  #   - 42 jaar (geboren 1984-03-15)
  #   - Pwet-uitkering, doelgroep banenafspraak
  #   - Geschatte loonwaarde 60% van WML
  #   - In dienst per 1 januari 2026 bij logistiek MKB via gemeente
  #   - €15 per uur × 32 uur per week × 52 weken
  #     = 1664 verloonde uren, jaarloon €24.960 (2.496.000 eurocent)
  #     (gecorrigeerd 25 oktober 2026: stond op €12, onder het
  #     minimumuurloon van €14,99 per 1 juli 2026, WML art. 8 lid 1 a
  #     met de indexatieregeling; het uurloon geldt sinds 2024 ongeacht
  #     de normale arbeidsduur. De LKV banenafspraak (Wtl 2.10-2.13) kent
  #     geen uurloongrens; het bedrag hangt alleen af van de verloonde uren.)
  #
  # Peildatum 2026-07-01: de machine_readable hangt op de
  # 2026-07-01-wetsversies, dus die peildatum laadt precies wat wij
  # hebben gemodelleerd. Kanttekening + drift-uitleg: zie
  # financieel_cv_sadee.feature.

  # Het doelgroepregister komt niet meer als losse parameter binnen: de
  # engine leidt het af via Wfsv artikel 38b. Koen komt daar binnen op
  # grond van lid 1 onderdeel a — toegeleid vanuit de Participatiewet, met
  # een door het college vastgestelde loonwaarde (60%) onder het
  # minimumloon; een UWV-vaststelling is er niet. Alle andere gronden
  # staan uit, zodat de trace laat zien wélke grond de registratie draagt.
  # Koen is in dienst, dus verricht_arbeid_in_dienstbetrekking is waar
  # (gecorrigeerd 25 oktober 2026; telt alleen bij onderdeel c en verandert
  # de uitkomst niet).

  # De categorie-indeling is niet langer een vinkje. Artikel 2.1 haalt
  # 'arbeidsgehandicapte werknemer' uit artikel 2.6 en 'herplaatsen' uit
  # artikel 2.14, precies zoals het de banenafspraak uit Wfsv 38b haalt.
  # Wat hieronder binnenkomt zijn de feiten die die artikelen nodig hebben.
  # Voor deze persona staan ze alle tien uit: geen uitkeringsverleden in de
  # maand vóór aanvang, geen hervatting bij dezelfde werkgever, en — de
  # harde eis — geen doelgroepverklaring voor categorie a of c.

  Scenario: Werkgever ontvangt €1.680,64 per jaar LKV-banenafspraak voor Koen (uitkomst heeft_recht_op_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                      | 999990101  |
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
      | is_pwet_toegeleid_of_lks_lid_2 | true |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | true |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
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

  Scenario: Werkgever ontvangt €1.680,64 per jaar LKV-banenafspraak voor Koen (uitkomst categorie_lkv)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                      | 999990101  |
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
      | is_pwet_toegeleid_of_lks_lid_2 | true |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | true |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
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
    And output "categorie_lkv" equals "banenafspraak"

  Scenario: Werkgever ontvangt €1.680,64 per jaar LKV-banenafspraak voor Koen (uitkomst tegemoetkoming_banenafspraak_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                      | 999990101  |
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
      | is_pwet_toegeleid_of_lks_lid_2 | true |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | true |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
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

  Scenario: Werkgever ontvangt €1.680,64 per jaar LKV-banenafspraak voor Koen (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                      | 999990101  |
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
      | is_pwet_toegeleid_of_lks_lid_2 | true |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | true |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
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
    And output "hoogte_lkv_per_jaar_eurocent" equals 168064
