Feature: Doelgroepregister banenafspraak, Wfsv artikel 38b
  Als UWV
  Wil ik per persoon kunnen vaststellen of hij tot de doelgroep
  banenafspraak behoort en op welke grond
  Zodat de regelingen die daarop steunen — het loonkostenvoordeel
  banenafspraak (Wtl 2.10) en de no-riskpolis (Ziektewet 29b lid 2
  onderdeel e) — dezelfde vaststelling gebruiken

  # Artikel 38b is de kapstok onder het Financieel CV: zowel de Wtl als de
  # Ziektewet halen het doelgroepregister hier op via een source-verwijzing.
  # Tot deze ronde had het artikel geen enkel scenario, waardoor de kapstok
  # zelf nooit werd doorgerekend en een fout erin pas verderop zichtbaar
  # zou worden — of helemaal niet.
  #
  # Structuur van het artikel:
  #   - lid 1 kent zes gronden (a t/m f), lid 2 een zevende, lid 6 een
  #     blijfgrond voor wie ooit aan lid 1 of 2 voldeed;
  #   - de chapeau van lid 1 sluit uit wie volgens Pwet 10b uitsluitend in
  #     een beschutte omgeving kan werken;
  #   - de uitkomst is: NIET uitgesloten EN ten minste één grond.
  #
  # Elk scenario assert elke grond afzonderlijk, niet alleen de eindwaarde.
  # Een verkeerde OF/EN in de eindregel flipt dan een checkpoint in plaats
  # van stilletjes hetzelfde antwoord te geven.
  #
  # Peildatum 2026-07-01, gelijk aan de persona-scenario's die deze
  # vaststelling consumeren.

  Background:
    Given the calculation date is "2026-07-01"

  # ────────────────────────────────────────────────────────────────────
  # De twee persona's uit het Financieel CV
  # ────────────────────────────────────────────────────────────────────

  # Koen komt binnen via onderdeel a: vanuit de Participatiewet toegeleid
  # naar een dienstbetrekking, met een door het college vastgestelde
  # loonwaarde (60%) die bij voltijdse arbeid onder het minimumloon ligt.
  # Een UWV-vaststelling op verzoek van het college is er niet; onderdeel a
  # laat beide routes toe. Dit is dezelfde grond die zijn
  # loonkostensubsidie draagt. Koen is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (telt alleen bij c).
  # vaststelling_door is in het model een constante ('UWV', het orgaan dat
  # het register bijhoudt) en zegt niets over wie de loonwaarde vaststelde.
  Scenario: Koen staat in het register op grond van onderdeel a (uitkomst voldoet_aan_grond_38b_1_a)
    Given the following parameters:
      | bsn                                                      | 999990101  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_a" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_a" is true

  # Koen komt binnen via onderdeel a: vanuit de Participatiewet toegeleid
  # naar een dienstbetrekking, met een door het college vastgestelde
  # loonwaarde (60%) die bij voltijdse arbeid onder het minimumloon ligt.
  # Een UWV-vaststelling op verzoek van het college is er niet; onderdeel a
  # laat beide routes toe. Dit is dezelfde grond die zijn
  # loonkostensubsidie draagt. Koen is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (telt alleen bij c).
  # vaststelling_door is in het model een constante ('UWV', het orgaan dat
  # het register bijhoudt) en zegt niets over wie de loonwaarde vaststelde.
  Scenario: Koen staat in het register op grond van onderdeel a (uitkomst voldoet_aan_grond_38b_1_b)
    Given the following parameters:
      | bsn                                                      | 999990101  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_b" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_b" is false

  # Koen komt binnen via onderdeel a: vanuit de Participatiewet toegeleid
  # naar een dienstbetrekking, met een door het college vastgestelde
  # loonwaarde (60%) die bij voltijdse arbeid onder het minimumloon ligt.
  # Een UWV-vaststelling op verzoek van het college is er niet; onderdeel a
  # laat beide routes toe. Dit is dezelfde grond die zijn
  # loonkostensubsidie draagt. Koen is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (telt alleen bij c).
  # vaststelling_door is in het model een constante ('UWV', het orgaan dat
  # het register bijhoudt) en zegt niets over wie de loonwaarde vaststelde.
  Scenario: Koen staat in het register op grond van onderdeel a (uitkomst voldoet_aan_grond_38b_1_c)
    Given the following parameters:
      | bsn                                                      | 999990101  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_c" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_c" is false

  # Koen komt binnen via onderdeel a: vanuit de Participatiewet toegeleid
  # naar een dienstbetrekking, met een door het college vastgestelde
  # loonwaarde (60%) die bij voltijdse arbeid onder het minimumloon ligt.
  # Een UWV-vaststelling op verzoek van het college is er niet; onderdeel a
  # laat beide routes toe. Dit is dezelfde grond die zijn
  # loonkostensubsidie draagt. Koen is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (telt alleen bij c).
  # vaststelling_door is in het model een constante ('UWV', het orgaan dat
  # het register bijhoudt) en zegt niets over wie de loonwaarde vaststelde.
  Scenario: Koen staat in het register op grond van onderdeel a (uitkomst voldoet_aan_grond_38b_1_d)
    Given the following parameters:
      | bsn                                                      | 999990101  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_d" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_d" is false

  # Koen komt binnen via onderdeel a: vanuit de Participatiewet toegeleid
  # naar een dienstbetrekking, met een door het college vastgestelde
  # loonwaarde (60%) die bij voltijdse arbeid onder het minimumloon ligt.
  # Een UWV-vaststelling op verzoek van het college is er niet; onderdeel a
  # laat beide routes toe. Dit is dezelfde grond die zijn
  # loonkostensubsidie draagt. Koen is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (telt alleen bij c).
  # vaststelling_door is in het model een constante ('UWV', het orgaan dat
  # het register bijhoudt) en zegt niets over wie de loonwaarde vaststelde.
  Scenario: Koen staat in het register op grond van onderdeel a (uitkomst voldoet_aan_grond_38b_1_e)
    Given the following parameters:
      | bsn                                                      | 999990101  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_e" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_e" is false

  # Koen komt binnen via onderdeel a: vanuit de Participatiewet toegeleid
  # naar een dienstbetrekking, met een door het college vastgestelde
  # loonwaarde (60%) die bij voltijdse arbeid onder het minimumloon ligt.
  # Een UWV-vaststelling op verzoek van het college is er niet; onderdeel a
  # laat beide routes toe. Dit is dezelfde grond die zijn
  # loonkostensubsidie draagt. Koen is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (telt alleen bij c).
  # vaststelling_door is in het model een constante ('UWV', het orgaan dat
  # het register bijhoudt) en zegt niets over wie de loonwaarde vaststelde.
  Scenario: Koen staat in het register op grond van onderdeel a (uitkomst voldoet_aan_grond_38b_1_f)
    Given the following parameters:
      | bsn                                                      | 999990101  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_f" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_f" is false

  # Koen komt binnen via onderdeel a: vanuit de Participatiewet toegeleid
  # naar een dienstbetrekking, met een door het college vastgestelde
  # loonwaarde (60%) die bij voltijdse arbeid onder het minimumloon ligt.
  # Een UWV-vaststelling op verzoek van het college is er niet; onderdeel a
  # laat beide routes toe. Dit is dezelfde grond die zijn
  # loonkostensubsidie draagt. Koen is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (telt alleen bij c).
  # vaststelling_door is in het model een constante ('UWV', het orgaan dat
  # het register bijhoudt) en zegt niets over wie de loonwaarde vaststelde.
  Scenario: Koen staat in het register op grond van onderdeel a (uitkomst voldoet_aan_grond_38b_2)
    Given the following parameters:
      | bsn                                                      | 999990101  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_2" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_2" is false

  # Koen komt binnen via onderdeel a: vanuit de Participatiewet toegeleid
  # naar een dienstbetrekking, met een door het college vastgestelde
  # loonwaarde (60%) die bij voltijdse arbeid onder het minimumloon ligt.
  # Een UWV-vaststelling op verzoek van het college is er niet; onderdeel a
  # laat beide routes toe. Dit is dezelfde grond die zijn
  # loonkostensubsidie draagt. Koen is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (telt alleen bij c).
  # vaststelling_door is in het model een constante ('UWV', het orgaan dat
  # het register bijhoudt) en zegt niets over wie de loonwaarde vaststelde.
  Scenario: Koen staat in het register op grond van onderdeel a (uitkomst voldoet_aan_grond_38b_6)
    Given the following parameters:
      | bsn                                                      | 999990101  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_6" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_6" is false

  # Koen komt binnen via onderdeel a: vanuit de Participatiewet toegeleid
  # naar een dienstbetrekking, met een door het college vastgestelde
  # loonwaarde (60%) die bij voltijdse arbeid onder het minimumloon ligt.
  # Een UWV-vaststelling op verzoek van het college is er niet; onderdeel a
  # laat beide routes toe. Dit is dezelfde grond die zijn
  # loonkostensubsidie draagt. Koen is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (telt alleen bij c).
  # vaststelling_door is in het model een constante ('UWV', het orgaan dat
  # het register bijhoudt) en zegt niets over wie de loonwaarde vaststelde.
  Scenario: Koen staat in het register op grond van onderdeel a (uitkomst is_arbeidsbeperkte)
    Given the following parameters:
      | bsn                                                      | 999990101  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_arbeidsbeperkte" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "is_arbeidsbeperkte" is true

  # Koen komt binnen via onderdeel a: vanuit de Participatiewet toegeleid
  # naar een dienstbetrekking, met een door het college vastgestelde
  # loonwaarde (60%) die bij voltijdse arbeid onder het minimumloon ligt.
  # Een UWV-vaststelling op verzoek van het college is er niet; onderdeel a
  # laat beide routes toe. Dit is dezelfde grond die zijn
  # loonkostensubsidie draagt. Koen is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (telt alleen bij c).
  # vaststelling_door is in het model een constante ('UWV', het orgaan dat
  # het register bijhoudt) en zegt niets over wie de loonwaarde vaststelde.
  Scenario: Koen staat in het register op grond van onderdeel a (uitkomst grond_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | 999990101  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "grond_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "grond_opname_doelgroepregister" equals "pwet_lks_uwv_loonwaarde"

  # Koen komt binnen via onderdeel a: vanuit de Participatiewet toegeleid
  # naar een dienstbetrekking, met een door het college vastgestelde
  # loonwaarde (60%) die bij voltijdse arbeid onder het minimumloon ligt.
  # Een UWV-vaststelling op verzoek van het college is er niet; onderdeel a
  # laat beide routes toe. Dit is dezelfde grond die zijn
  # loonkostensubsidie draagt. Koen is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (telt alleen bij c).
  # vaststelling_door is in het model een constante ('UWV', het orgaan dat
  # het register bijhoudt) en zegt niets over wie de loonwaarde vaststelde.
  Scenario: Koen staat in het register op grond van onderdeel a (uitkomst datum_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | 999990101  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "datum_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "datum_opname_doelgroepregister" equals "2025-11-03"

  # Koen komt binnen via onderdeel a: vanuit de Participatiewet toegeleid
  # naar een dienstbetrekking, met een door het college vastgestelde
  # loonwaarde (60%) die bij voltijdse arbeid onder het minimumloon ligt.
  # Een UWV-vaststelling op verzoek van het college is er niet; onderdeel a
  # laat beide routes toe. Dit is dezelfde grond die zijn
  # loonkostensubsidie draagt. Koen is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking is waar (telt alleen bij c).
  # vaststelling_door is in het model een constante ('UWV', het orgaan dat
  # het register bijhoudt) en zegt niets over wie de loonwaarde vaststelde.
  Scenario: Koen staat in het register op grond van onderdeel a (uitkomst vaststelling_door)
    Given the following parameters:
      | bsn                                                      | 999990101  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "vaststelling_door" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "vaststelling_door" equals "UWV"

  # Sadee komt binnen via onderdeel c: recht op arbeidsondersteuning
  # Wajong. Onderdeel c kent geen absolute uitsluiting (juristronde 3,
  # 8 september 2026): wie duurzaam geen mogelijkheden tot
  # arbeidsparticipatie heeft (Wajong 1a:1) telt alleen mee als hij arbeid
  # verricht in een dienstbetrekking. Bij Sadee staat 'duurzaam geen
  # mogelijkheden' uit, en zij is in dienst; de twin-scenario's hieronder
  # zetten de beide assen om.
  Scenario: Sadee staat in het register op grond van onderdeel c (uitkomst voldoet_aan_grond_38b_1_a)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_a" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_a" is false

  # Sadee komt binnen via onderdeel c: recht op arbeidsondersteuning
  # Wajong. Onderdeel c kent geen absolute uitsluiting (juristronde 3,
  # 8 september 2026): wie duurzaam geen mogelijkheden tot
  # arbeidsparticipatie heeft (Wajong 1a:1) telt alleen mee als hij arbeid
  # verricht in een dienstbetrekking. Bij Sadee staat 'duurzaam geen
  # mogelijkheden' uit, en zij is in dienst; de twin-scenario's hieronder
  # zetten de beide assen om.
  Scenario: Sadee staat in het register op grond van onderdeel c (uitkomst voldoet_aan_grond_38b_1_c)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_c" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_c" is true

  # Sadee komt binnen via onderdeel c: recht op arbeidsondersteuning
  # Wajong. Onderdeel c kent geen absolute uitsluiting (juristronde 3,
  # 8 september 2026): wie duurzaam geen mogelijkheden tot
  # arbeidsparticipatie heeft (Wajong 1a:1) telt alleen mee als hij arbeid
  # verricht in een dienstbetrekking. Bij Sadee staat 'duurzaam geen
  # mogelijkheden' uit, en zij is in dienst; de twin-scenario's hieronder
  # zetten de beide assen om.
  Scenario: Sadee staat in het register op grond van onderdeel c (uitkomst voldoet_aan_grond_38b_2)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_2" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_2" is false

  # Sadee komt binnen via onderdeel c: recht op arbeidsondersteuning
  # Wajong. Onderdeel c kent geen absolute uitsluiting (juristronde 3,
  # 8 september 2026): wie duurzaam geen mogelijkheden tot
  # arbeidsparticipatie heeft (Wajong 1a:1) telt alleen mee als hij arbeid
  # verricht in een dienstbetrekking. Bij Sadee staat 'duurzaam geen
  # mogelijkheden' uit, en zij is in dienst; de twin-scenario's hieronder
  # zetten de beide assen om.
  Scenario: Sadee staat in het register op grond van onderdeel c (uitkomst voldoet_aan_grond_38b_6)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_6" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_6" is false

  # Sadee komt binnen via onderdeel c: recht op arbeidsondersteuning
  # Wajong. Onderdeel c kent geen absolute uitsluiting (juristronde 3,
  # 8 september 2026): wie duurzaam geen mogelijkheden tot
  # arbeidsparticipatie heeft (Wajong 1a:1) telt alleen mee als hij arbeid
  # verricht in een dienstbetrekking. Bij Sadee staat 'duurzaam geen
  # mogelijkheden' uit, en zij is in dienst; de twin-scenario's hieronder
  # zetten de beide assen om.
  Scenario: Sadee staat in het register op grond van onderdeel c (uitkomst is_arbeidsbeperkte)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_arbeidsbeperkte" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "is_arbeidsbeperkte" is true

  # Sadee komt binnen via onderdeel c: recht op arbeidsondersteuning
  # Wajong. Onderdeel c kent geen absolute uitsluiting (juristronde 3,
  # 8 september 2026): wie duurzaam geen mogelijkheden tot
  # arbeidsparticipatie heeft (Wajong 1a:1) telt alleen mee als hij arbeid
  # verricht in een dienstbetrekking. Bij Sadee staat 'duurzaam geen
  # mogelijkheden' uit, en zij is in dienst; de twin-scenario's hieronder
  # zetten de beide assen om.
  Scenario: Sadee staat in het register op grond van onderdeel c (uitkomst grond_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "grond_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "grond_opname_doelgroepregister" equals "wajong"

  # Sadee komt binnen via onderdeel c: recht op arbeidsondersteuning
  # Wajong. Onderdeel c kent geen absolute uitsluiting (juristronde 3,
  # 8 september 2026): wie duurzaam geen mogelijkheden tot
  # arbeidsparticipatie heeft (Wajong 1a:1) telt alleen mee als hij arbeid
  # verricht in een dienstbetrekking. Bij Sadee staat 'duurzaam geen
  # mogelijkheden' uit, en zij is in dienst; de twin-scenario's hieronder
  # zetten de beide assen om.
  Scenario: Sadee staat in het register op grond van onderdeel c (uitkomst datum_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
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
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "datum_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "datum_opname_doelgroepregister" equals "2023-09-12"

  # Twin van het vorige scenario: precies één as verschilt. Wie duurzaam
  # geen mogelijkheden tot arbeidsparticipatie heeft valt buiten onderdeel
  # c zolang hij niet werkt — en zonder andere grond dus buiten het
  # register. De slotzin van onderdeel c is geen uitsluiting maar een
  # voorwaardelijke insluiting; het scenario hieronder zet die aan.
  Scenario: Wajong met duurzaam geen mogelijkheden en zonder werk valt buiten onderdeel c (uitkomst voldoet_aan_grond_38b_1_c)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | true       |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | true       |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | true |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_c" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_c" is false

  # Twin van het vorige scenario: precies één as verschilt. Wie duurzaam
  # geen mogelijkheden tot arbeidsparticipatie heeft valt buiten onderdeel
  # c zolang hij niet werkt — en zonder andere grond dus buiten het
  # register. De slotzin van onderdeel c is geen uitsluiting maar een
  # voorwaardelijke insluiting; het scenario hieronder zet die aan.
  Scenario: Wajong met duurzaam geen mogelijkheden en zonder werk valt buiten onderdeel c (uitkomst is_arbeidsbeperkte)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | true       |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | true       |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | true |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_arbeidsbeperkte" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "is_arbeidsbeperkte" is false

  # Twin van het vorige scenario: precies één as verschilt. Wie duurzaam
  # geen mogelijkheden tot arbeidsparticipatie heeft valt buiten onderdeel
  # c zolang hij niet werkt — en zonder andere grond dus buiten het
  # register. De slotzin van onderdeel c is geen uitsluiting maar een
  # voorwaardelijke insluiting; het scenario hieronder zet die aan.
  Scenario: Wajong met duurzaam geen mogelijkheden en zonder werk valt buiten onderdeel c (uitkomst grond_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | true       |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | true       |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | true |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "grond_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "grond_opname_doelgroepregister" equals "geen"

  # Derde as: dezelfde persoon, nu met een dienstbetrekking. Onderdeel c
  # sluit wie duurzaam geen mogelijkheden tot arbeidsparticipatie heeft
  # niet uit, maar merkt hem "slechts aan als arbeidsbeperkte indien die
  # persoon arbeid verricht in een dienstbetrekking". Werkt hij, dan telt
  # hij dus wel mee voor de banenafspraak.
  #
  # Tot 2026-09-08 modelleerde de YAML de slotzin als een absolute
  # uitsluiting (AND NOT duurzaam_geen_mogelijkheden). Gecorrigeerd na
  # juristfeedback ronde 3.
  Scenario: Wajong met duurzaam geen mogelijkheden telt wel mee zodra hij werkt (uitkomst voldoet_aan_grond_38b_1_c)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | true       |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | true       |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | true |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_c" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_c" is true

  # Derde as: dezelfde persoon, nu met een dienstbetrekking. Onderdeel c
  # sluit wie duurzaam geen mogelijkheden tot arbeidsparticipatie heeft
  # niet uit, maar merkt hem "slechts aan als arbeidsbeperkte indien die
  # persoon arbeid verricht in een dienstbetrekking". Werkt hij, dan telt
  # hij dus wel mee voor de banenafspraak.
  #
  # Tot 2026-09-08 modelleerde de YAML de slotzin als een absolute
  # uitsluiting (AND NOT duurzaam_geen_mogelijkheden). Gecorrigeerd na
  # juristfeedback ronde 3.
  Scenario: Wajong met duurzaam geen mogelijkheden telt wel mee zodra hij werkt (uitkomst is_arbeidsbeperkte)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | true       |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | true       |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | true |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_arbeidsbeperkte" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "is_arbeidsbeperkte" is true

  # Derde as: dezelfde persoon, nu met een dienstbetrekking. Onderdeel c
  # sluit wie duurzaam geen mogelijkheden tot arbeidsparticipatie heeft
  # niet uit, maar merkt hem "slechts aan als arbeidsbeperkte indien die
  # persoon arbeid verricht in een dienstbetrekking". Werkt hij, dan telt
  # hij dus wel mee voor de banenafspraak.
  #
  # Tot 2026-09-08 modelleerde de YAML de slotzin als een absolute
  # uitsluiting (AND NOT duurzaam_geen_mogelijkheden). Gecorrigeerd na
  # juristfeedback ronde 3.
  Scenario: Wajong met duurzaam geen mogelijkheden telt wel mee zodra hij werkt (uitkomst grond_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | true       |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | true       |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | true |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "grond_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "grond_opname_doelgroepregister" equals "wajong"

  # Derde as: dezelfde persoon, nu met een dienstbetrekking. Onderdeel c
  # sluit wie duurzaam geen mogelijkheden tot arbeidsparticipatie heeft
  # niet uit, maar merkt hem "slechts aan als arbeidsbeperkte indien die
  # persoon arbeid verricht in een dienstbetrekking". Werkt hij, dan telt
  # hij dus wel mee voor de banenafspraak.
  #
  # Tot 2026-09-08 modelleerde de YAML de slotzin als een absolute
  # uitsluiting (AND NOT duurzaam_geen_mogelijkheden). Gecorrigeerd na
  # juristfeedback ronde 3.
  Scenario: Wajong met duurzaam geen mogelijkheden telt wel mee zodra hij werkt (uitkomst datum_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | true       |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | true       |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | true |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "datum_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "datum_opname_doelgroepregister" equals "2023-09-12"

  # Tegenproef op de nieuwe as: zonder Wajong-recht opent een
  # dienstbetrekking op zichzelf niets. De slotzin werkt alleen binnen
  # onderdeel c, niet als zelfstandige grond.
  Scenario: Een dienstbetrekking alleen opent onderdeel c niet (uitkomst voldoet_aan_grond_38b_1_c)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | true       |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | true |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_c" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_c" is false

  # ────────────────────────────────────────────────────────────────────
  # De overige gronden — elk apart, zodat geen tak ongetest blijft
  #
  # Onderdeel d wordt sinds 2026-09-28 niet meer als kale vlag aangeleverd
  # maar gevuld door Besluit Wfsv artikel 2.24: wie uit het praktijkonderwijs
  # of het voortgezet speciaal onderwijs komt en zich schriftelijk bij het UWV
  # meldt. De kolom d zet daarom die twee feiten, niet één parameter.
  # ────────────────────────────────────────────────────────────────────

  # Tegenproef op de nieuwe as: zonder Wajong-recht opent een
  # dienstbetrekking op zichzelf niets. De slotzin werkt alleen binnen
  # onderdeel c, niet als zelfstandige grond.
  Scenario: Een dienstbetrekking alleen opent onderdeel c niet (uitkomst is_arbeidsbeperkte)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | true       |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | true |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_arbeidsbeperkte" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "is_arbeidsbeperkte" is false

  # ────────────────────────────────────────────────────────────────────
  # De overige gronden — elk apart, zodat geen tak ongetest blijft
  #
  # Onderdeel d wordt sinds 2026-09-28 niet meer als kale vlag aangeleverd
  # maar gevuld door Besluit Wfsv artikel 2.24: wie uit het praktijkonderwijs
  # of het voortgezet speciaal onderwijs komt en zich schriftelijk bij het UWV
  # meldt. De kolom d zet daarom die twee feiten, niet één parameter.
  # ────────────────────────────────────────────────────────────────────

  # Tegenproef op de nieuwe as: zonder Wajong-recht opent een
  # dienstbetrekking op zichzelf niets. De slotzin werkt alleen binnen
  # onderdeel c, niet als zelfstandige grond.
  Scenario: Een dienstbetrekking alleen opent onderdeel c niet (uitkomst grond_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | 999990100  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | true       |
      | verricht_arbeid_in_dienstbetrekking                      | true       |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | true |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "grond_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "grond_opname_doelgroepregister" equals "geen"

  # ────────────────────────────────────────────────────────────────────
  # De overige gronden — elk apart, zodat geen tak ongetest blijft
  #
  # Onderdeel d wordt sinds 2026-09-28 niet meer als kale vlag aangeleverd
  # maar gevuld door Besluit Wfsv artikel 2.24: wie uit het praktijkonderwijs
  # of het voortgezet speciaal onderwijs komt en zich schriftelijk bij het UWV
  # meldt. De kolom d zet daarom die twee feiten, niet één parameter.
  # ────────────────────────────────────────────────────────────────────

  # BSN per grond een eigen testpersoon (2026-10-25; voorheen deelden de
  # Outline en de twee scenario's hieronder één BSN, ook met personen in de
  # Wajong en de Participatiewet).
  Scenario Outline: Elke afzonderlijke grond opent het register: <grond> (uitkomst is_arbeidsbeperkte)
    Given the following parameters:
      | bsn                                                      | <bsn>      |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | <a> |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | <a> |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | <b>        |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | <c>        |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | <e> |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | <e> |
      | laatste_dag_persoon_lid_1_b_of_c | <fdatum> |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | <lid2>     |
      | datum_eerste_opname_doelgroepregister                    | 2024-05-01 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | <d> |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | <d> |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | <lid2> |
      | verzoek_van_college_of_eigen_aanvraag | <lid2> |
    When I evaluate "is_arbeidsbeperkte" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "is_arbeidsbeperkte" is true

    Examples:
      | grond | bsn | a | b | c | d | e | f | lid2 | opnamegrond | fdatum |
      | onderdeel b, Wsw | 999990733 | false | true | false | false | false | false | false | wsw | null |
      | onderdeel d | 999990734 | false | false | false | true | false | false | false | amvb_38b_1_d | null |
      | onderdeel e | 999990735 | false | false | false | false | true | false | false | pwet_uwv_wml_eigen_verzoek | null |
      | onderdeel f | 999990736 | false | false | false | false | false | true | false | overgangsrecht_38b_1_f | 2014-06-30 |
      | lid 2 | 999990737 | false | false | false | false | false | false | true | jonggehandicapt_uwv_oordeel | null |

  # BSN per grond een eigen testpersoon (2026-10-25; voorheen deelden de
  # Outline en de twee scenario's hieronder één BSN, ook met personen in de
  # Wajong en de Participatiewet).
  Scenario Outline: Elke afzonderlijke grond opent het register: <grond> (uitkomst grond_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | <bsn>      |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | <a> |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | <a> |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | <b>        |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | <c>        |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | <e> |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | <e> |
      | laatste_dag_persoon_lid_1_b_of_c | <fdatum> |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | <lid2>     |
      | datum_eerste_opname_doelgroepregister                    | 2024-05-01 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | <d> |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | <d> |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | <lid2> |
      | verzoek_van_college_of_eigen_aanvraag | <lid2> |
    When I evaluate "grond_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "grond_opname_doelgroepregister" equals "<opnamegrond>"

    Examples:
      | grond | bsn | a | b | c | d | e | f | lid2 | opnamegrond | fdatum |
      | onderdeel b, Wsw | 999990733 | false | true | false | false | false | false | false | wsw | null |
      | onderdeel d | 999990734 | false | false | false | true | false | false | false | amvb_38b_1_d | null |
      | onderdeel e | 999990735 | false | false | false | false | true | false | false | pwet_uwv_wml_eigen_verzoek | null |
      | onderdeel f | 999990736 | false | false | false | false | false | true | false | overgangsrecht_38b_1_f | 2014-06-30 |
      | lid 2 | 999990737 | false | false | false | false | false | false | true | jonggehandicapt_uwv_oordeel | null |

  # Toegevoegd 2026-10-11: onderdeel g stond niet in de Outline. Een WGA-
  # gerechtigde voor wie bij wijze van experiment (Wet SUWI 82a) loondispensatie
  # is ingezet, telt als arbeidsbeperkte.
  Scenario: Onderdeel g, WGA-uitkering met het experiment loondispensatie (uitkomst voldoet_aan_grond_38b_1_g)
    Given the following parameters:
      | bsn                                                      | 999990738  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false        |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false        |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false     |
      | datum_eerste_opname_doelgroepregister                    | 2024-05-01 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | true |
      | experiment_instrument_82a_suwi_ingezet | true |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_g" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_g" is true

  # Toegevoegd 2026-10-11: onderdeel g stond niet in de Outline. Een WGA-
  # gerechtigde voor wie bij wijze van experiment (Wet SUWI 82a) loondispensatie
  # is ingezet, telt als arbeidsbeperkte.
  Scenario: Onderdeel g, WGA-uitkering met het experiment loondispensatie (uitkomst is_arbeidsbeperkte)
    Given the following parameters:
      | bsn                                                      | 999990738  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false        |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false        |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false     |
      | datum_eerste_opname_doelgroepregister                    | 2024-05-01 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | true |
      | experiment_instrument_82a_suwi_ingezet | true |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_arbeidsbeperkte" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "is_arbeidsbeperkte" is true

  # Toegevoegd 2026-10-11: onderdeel g stond niet in de Outline. Een WGA-
  # gerechtigde voor wie bij wijze van experiment (Wet SUWI 82a) loondispensatie
  # is ingezet, telt als arbeidsbeperkte.
  Scenario: Onderdeel g, WGA-uitkering met het experiment loondispensatie (uitkomst grond_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | 999990738  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | 60 |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false        |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false        |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false     |
      | datum_eerste_opname_doelgroepregister                    | 2024-05-01 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | true |
      | experiment_instrument_82a_suwi_ingezet | true |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "grond_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "grond_opname_doelgroepregister" equals "wga_met_experiment_38b_1_g"

  # Onderdeel f kent, net als c, een eigen tegen-uitsluiting: wie destijds
  # onder lid 1.c viel maar inmiddels duurzaam geen mogelijkheden heeft,
  # houdt het overgangsrecht niet.
  Scenario: Tegen-uitsluiting van onderdeel f neutraliseert het overgangsrecht (uitkomst voldoet_aan_grond_38b_1_f)
    Given the following parameters:
      | bsn                                                      | 999990739  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | 2014-06-30 |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | true       |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2014-02-01 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_f" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_f" is false

  # ────────────────────────────────────────────────────────────────────
  # Lid 6 — de blijfgrond
  # ────────────────────────────────────────────────────────────────────

  # Onderdeel f kent, net als c, een eigen tegen-uitsluiting: wie destijds
  # onder lid 1.c viel maar inmiddels duurzaam geen mogelijkheden heeft,
  # houdt het overgangsrecht niet.
  Scenario: Tegen-uitsluiting van onderdeel f neutraliseert het overgangsrecht (uitkomst is_arbeidsbeperkte)
    Given the following parameters:
      | bsn                                                      | 999990739  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | 2014-06-30 |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | true       |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2014-02-01 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_arbeidsbeperkte" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "is_arbeidsbeperkte" is false

  # ────────────────────────────────────────────────────────────────────
  # Lid 6 — de blijfgrond
  # ────────────────────────────────────────────────────────────────────

  # Wie ooit aan lid 1 of 2 voldeed en van wie de registratie nog niet is
  # geëindigd, blijft in de doelgroep, ook als de oorspronkelijke grond
  # inmiddels is vervallen. Zonder deze regel verliest iemand in één klap
  # het LKV, de no-riskpolis en de loonkostensubsidie.
  Scenario: Lid 6 houdt iemand in het register nadat zijn oorspronkelijke grond verviel (uitkomst voldoet_aan_grond_38b_1_a)
    Given the following parameters:
      | bsn                                                      | 999990103  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2019-06-17 |
      | was_arbeidsbeperkte_lid_1_of_2                           | true       |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_a" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_a" is false
    # Lid 6 heeft sinds de fideliteitsaudit een eigen tak in
    # grond_opname_doelgroepregister. Daarvoor viel dit geval terug op de
    # default, zodat iemand wél arbeidsbeperkte was terwijl het veld dat de
    # grond benoemt "geen" zei — twee uitkomsten van hetzelfde artikel die
    # elkaar tegenspraken.

  # Wie ooit aan lid 1 of 2 voldeed en van wie de registratie nog niet is
  # geëindigd, blijft in de doelgroep, ook als de oorspronkelijke grond
  # inmiddels is vervallen. Zonder deze regel verliest iemand in één klap
  # het LKV, de no-riskpolis en de loonkostensubsidie.
  Scenario: Lid 6 houdt iemand in het register nadat zijn oorspronkelijke grond verviel (uitkomst voldoet_aan_grond_38b_2)
    Given the following parameters:
      | bsn                                                      | 999990103  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2019-06-17 |
      | was_arbeidsbeperkte_lid_1_of_2                           | true       |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_2" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_2" is false
    # Lid 6 heeft sinds de fideliteitsaudit een eigen tak in
    # grond_opname_doelgroepregister. Daarvoor viel dit geval terug op de
    # default, zodat iemand wél arbeidsbeperkte was terwijl het veld dat de
    # grond benoemt "geen" zei — twee uitkomsten van hetzelfde artikel die
    # elkaar tegenspraken.

  # Wie ooit aan lid 1 of 2 voldeed en van wie de registratie nog niet is
  # geëindigd, blijft in de doelgroep, ook als de oorspronkelijke grond
  # inmiddels is vervallen. Zonder deze regel verliest iemand in één klap
  # het LKV, de no-riskpolis en de loonkostensubsidie.
  Scenario: Lid 6 houdt iemand in het register nadat zijn oorspronkelijke grond verviel (uitkomst voldoet_aan_grond_38b_6)
    Given the following parameters:
      | bsn                                                      | 999990103  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2019-06-17 |
      | was_arbeidsbeperkte_lid_1_of_2                           | true       |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_6" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_6" is true
    # Lid 6 heeft sinds de fideliteitsaudit een eigen tak in
    # grond_opname_doelgroepregister. Daarvoor viel dit geval terug op de
    # default, zodat iemand wél arbeidsbeperkte was terwijl het veld dat de
    # grond benoemt "geen" zei — twee uitkomsten van hetzelfde artikel die
    # elkaar tegenspraken.

  # Wie ooit aan lid 1 of 2 voldeed en van wie de registratie nog niet is
  # geëindigd, blijft in de doelgroep, ook als de oorspronkelijke grond
  # inmiddels is vervallen. Zonder deze regel verliest iemand in één klap
  # het LKV, de no-riskpolis en de loonkostensubsidie.
  Scenario: Lid 6 houdt iemand in het register nadat zijn oorspronkelijke grond verviel (uitkomst is_arbeidsbeperkte)
    Given the following parameters:
      | bsn                                                      | 999990103  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2019-06-17 |
      | was_arbeidsbeperkte_lid_1_of_2                           | true       |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_arbeidsbeperkte" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "is_arbeidsbeperkte" is true
    # Lid 6 heeft sinds de fideliteitsaudit een eigen tak in
    # grond_opname_doelgroepregister. Daarvoor viel dit geval terug op de
    # default, zodat iemand wél arbeidsbeperkte was terwijl het veld dat de
    # grond benoemt "geen" zei — twee uitkomsten van hetzelfde artikel die
    # elkaar tegenspraken.

  # Wie ooit aan lid 1 of 2 voldeed en van wie de registratie nog niet is
  # geëindigd, blijft in de doelgroep, ook als de oorspronkelijke grond
  # inmiddels is vervallen. Zonder deze regel verliest iemand in één klap
  # het LKV, de no-riskpolis en de loonkostensubsidie.
  Scenario: Lid 6 houdt iemand in het register nadat zijn oorspronkelijke grond verviel (uitkomst grond_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | 999990103  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2019-06-17 |
      | was_arbeidsbeperkte_lid_1_of_2                           | true       |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "grond_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    # Lid 6 heeft sinds de fideliteitsaudit een eigen tak in
    # grond_opname_doelgroepregister. Daarvoor viel dit geval terug op de
    # default, zodat iemand wél arbeidsbeperkte was terwijl het veld dat de
    # grond benoemt "geen" zei — twee uitkomsten van hetzelfde artikel die
    # elkaar tegenspraken.
    And output "grond_opname_doelgroepregister" equals "blijfgrond_38b_6"

  # Twin: dezelfde persoon, maar zijn registratie is beëindigd. Lid 6
  # vraagt om beide voorwaarden tegelijk.
  Scenario: Beëindigde registratie sluit de blijfgrond van lid 6 af (uitkomst voldoet_aan_grond_38b_6)
    Given the following parameters:
      | bsn                                                      | 999990103  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2019-06-17 |
      | was_arbeidsbeperkte_lid_1_of_2                           | true       |
      | registratie_nog_niet_geeindigd                           | false      |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_6" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_6" is false

  # ────────────────────────────────────────────────────────────────────
  # De chapeau-uitsluiting
  # ────────────────────────────────────────────────────────────────────

  # Twin: dezelfde persoon, maar zijn registratie is beëindigd. Lid 6
  # vraagt om beide voorwaarden tegelijk.
  Scenario: Beëindigde registratie sluit de blijfgrond van lid 6 af (uitkomst is_arbeidsbeperkte)
    Given the following parameters:
      | bsn                                                      | 999990103  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2019-06-17 |
      | was_arbeidsbeperkte_lid_1_of_2                           | true       |
      | registratie_nog_niet_geeindigd                           | false      |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_arbeidsbeperkte" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "is_arbeidsbeperkte" is false

  # ────────────────────────────────────────────────────────────────────
  # De chapeau-uitsluiting
  # ────────────────────────────────────────────────────────────────────

  # Wie volgens Pwet 10b lid 1 uitsluitend in een beschutte omgeving onder
  # aangepaste omstandigheden kan werken, is per definitie geen
  # arbeidsbeperkte in de zin van 38b — ook niet als een grond op zich
  # geldt. Dit is de enige plek waar een grond wordt overruled.
  Scenario: Beschut werk sluit uit, ook met een geldende grond (uitkomst voldoet_aan_grond_38b_1_a)
    Given the following parameters:
      | bsn                                                      | 999990104  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | true       |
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
      | datum_eerste_opname_doelgroepregister                    | 2025-01-06 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_grond_38b_1_a" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "voldoet_aan_grond_38b_1_a" is true
    # De grond geldt, de chapeau wint. Het veld dat de grond benoemt kijkt
    # niet naar de chapeau en noemt hem alsnog — zelfde gat als bij lid 6.

  # Wie volgens Pwet 10b lid 1 uitsluitend in een beschutte omgeving onder
  # aangepaste omstandigheden kan werken, is per definitie geen
  # arbeidsbeperkte in de zin van 38b — ook niet als een grond op zich
  # geldt. Dit is de enige plek waar een grond wordt overruled.
  Scenario: Beschut werk sluit uit, ook met een geldende grond (uitkomst is_arbeidsbeperkte)
    Given the following parameters:
      | bsn                                                      | 999990104  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | true       |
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
      | datum_eerste_opname_doelgroepregister                    | 2025-01-06 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_arbeidsbeperkte" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "is_arbeidsbeperkte" is false
    # De grond geldt, de chapeau wint. Het veld dat de grond benoemt kijkt
    # niet naar de chapeau en noemt hem alsnog — zelfde gat als bij lid 6.

  # Wie volgens Pwet 10b lid 1 uitsluitend in een beschutte omgeving onder
  # aangepaste omstandigheden kan werken, is per definitie geen
  # arbeidsbeperkte in de zin van 38b — ook niet als een grond op zich
  # geldt. Dit is de enige plek waar een grond wordt overruled.
  Scenario: Beschut werk sluit uit, ook met een geldende grond (uitkomst grond_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | 999990104  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | true       |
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
      | datum_eerste_opname_doelgroepregister                    | 2025-01-06 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "grond_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    # De grond geldt, de chapeau wint. Het veld dat de grond benoemt kijkt
    # niet naar de chapeau en noemt hem alsnog — zelfde gat als bij lid 6.
    And output "grond_opname_doelgroepregister" equals "pwet_lks_uwv_loonwaarde"

  # Sluitstuk: geen enkele grond, niets uitgesloten.
  Scenario: Zonder enige grond staat niemand in het register (uitkomst is_arbeidsbeperkte)
    Given the following parameters:
      | bsn                                                      | 999990105  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2026-01-01 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "is_arbeidsbeperkte" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "is_arbeidsbeperkte" is false

  # Sluitstuk: geen enkele grond, niets uitgesloten.
  Scenario: Zonder enige grond staat niemand in het register (uitkomst grond_opname_doelgroepregister)
    Given the following parameters:
      | bsn                                                      | 999990105  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2026-01-01 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "grond_opname_doelgroepregister" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "grond_opname_doelgroepregister" equals "geen"

  # Sluitstuk: geen enkele grond, niets uitgesloten.
  Scenario: Zonder enige grond staat niemand in het register (uitkomst verloonde_uren_definitie_actief)
    Given the following parameters:
      | bsn                                                      | 999990105  |
      | is_uitgesloten_beschut_werk_pwet_10b                     | false      |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | loonwaarde_percentage | null |
      | is_wsw_geindiceerd_of_oude_indicatie                     | false      |
      | heeft_wajong_arbeidsondersteuning_of_uitkering           | false      |
      | heeft_wajong_duurzaam_geen_mogelijkheden                 | false      |
      | verricht_arbeid_in_dienstbetrekking                      | false      |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden     | false      |
      | is_jonggehandicapt_uwv_oordeel_lid_2                     | false      |
      | datum_eerste_opname_doelgroepregister                    | 2026-01-01 |
      | was_arbeidsbeperkte_lid_1_of_2                           | false      |
      | registratie_nog_niet_geeindigd                           | true       |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "verloonde_uren_definitie_actief" of "wet_financiering_sociale_verzekeringen"
    Then the execution succeeds
    And output "verloonde_uren_definitie_actief" is true
