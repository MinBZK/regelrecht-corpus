Feature: Financieel CV, werkgever-perspectief, casus Sadee
  Als werkgever (MKB)
  Wil ik weten welke financiële voordelen ik krijg als ik Sadee aanneem
  Zodat ik een onderbouwd besluit kan nemen over het dienstverband

  # Afgeleid op 2026-10-09: datum_aanvraag_lks vervangt de boolean
  # "aanvraag binnen zes maanden". Waar die waar was, staat de aanvraag op een
  # maand na de aanvang van de dienstbetrekking; waar hij onwaar was, is er
  # geen aanvraag. Die datum is een aanname, geen gegeven uit de persona.

  # Afgeleid op 2026-10-25 (review B1): datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b
  # vervangt de boolean was_persoon_7_lid_1_a_of_7a_in_zes_maanden_voorafgaand
  # (Pwet 10d lid 2 onderdeel b). Waar die onwaar was, staat de datum op null:
  # de persoon was nooit zo'n persoon. Onderdeel b blijft dan onwaar en de
  # uitkomst gelijk.

  # Rechtgezet op 2026-10-25 (review C1): datum_ontstaan_recht_wajong was null,
  # terwijl het recht volgens de toelichting hieronder op 22 september 2014
  # ontstond; nu 2014-09-22. Sadee is in dienst, dus
  # verricht_arbeid_in_dienstbetrekking staat op waar. De uitkomsten blijven
  # gelijk: lid 2 onderdeel c vraagt een dienstbetrekking die vóór het
  # achttiende jaar en vóór het Wajong-recht begon (Sadee: 2024), en
  # verricht_arbeid_in_dienstbetrekking telt alleen bij "duurzaam geen
  # mogelijkheden".

  # Afgeleid op 2026-10-25 (review B2): geen_dienstbetrekking_elders_elf_weken_voor_einde_wachttijd
  # is vervangen door datum_aanvang_dienstbetrekking_andere_werkgever_lid_1_b_2 en
  # datum_einde_dienstbetrekking_andere_werkgever_lid_1_b_2. Het model leidt de
  # peildag van 29b lid 1 onderdeel b onder 2° (elf weken vóór peildatum_lid_1_b)
  # zelf af. Beide datums staan hier op null: geen van deze persona's had een
  # dienstbetrekking bij een andere werkgever. Waar de oude boolean onwaar was,
  # was dat een uit-waarde; onderdeel b opent daar nog steeds niet, omdat er
  # geen wachttijd is of de werknemer 35% of meer arbeidsongeschikt is.

  # Rechtgezet op 2026-10-25 (review C12): datum_voldaan_aan_lid_1 en
  # datum_aanvraag_arbeidsondersteuning_wajong staan op null in plaats van
  # 1900-01-01. Ze zijn nullable in de Wajong, en sinds deze datum ook in de
  # Ziektewet. eerste_dag_wachttijd_wia houdt 1900-01-01, omdat de WIA-parameter
  # waar hij heen gaat niet nullable is.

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

  # ────────────────────────────────────────────────────────────────────
  # NRP — Ziektewet artikel 29b
  # Sadee triggert lid 2.a (Wajong-status) én lid 2.e (banenafspraak).
  # Lid 2 geeft duur -1 (onbeperkt) en wint van de 5-jaars termijn van lid 1.
  #
  # Geen enkele doelgroep komt nog als losse vlag binnen (zie de toelichting
  # in financieel_cv_koen.feature). Sadee's Wajong-recht wordt afgeleid
  # uit Wajong artikel 2:15: jonggehandicapte, niet meer dan 75% van het
  # maatmaninkomen, geen uitsluitingsgrond, achttien of ouder, aanvraag
  # van 2 juni 2014 — zestien weken later, op 22 september 2014, ontstond
  # het recht, nog vóór de sluiting van de instroom per 1 januari 2015
  # (lid 4). Het doelgroepregister komt uit Wfsv 38b lid 1 onderdeel c.
  # Ze heeft geen loonkostensubsidie (die is voor de Pwet-doelgroep), dus
  # onderdeel e draagt alleen via het register.

  # Datums die alleen gelden als een bijbehorend feit waar is (eerste
  # ziektedag) staan op 1900-01-01 wanneer dat feit
  # onwaar is: de engine geeft een ontbrekende optionele parameter nog niet
  # als "geen waarde" door aan een andere wet, en de afleiding gebruikt de
  # datum dan niet.

  Scenario: Sadee krijgt no-risk polis als Wajonger op banenafspraakregister (uitkomst heeft_recht_op_wia_uitkering)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990100 |
      | geboortedatum | 1996-05-15 |
      | datum_aanvang_dienstbetrekking | 2024-01-01 |
      | is_verzekerde_wia | true |
      | is_ziek_geworden_wia | false |
      | eerste_dag_wachttijd_wia | 1900-01-01 |
      | verdiencapaciteit_percentage_maatmaninkomen | 100 |
      | is_medisch_duurzaam_wia | false |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7 | false |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog | false |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog | false |
      | is_rechtens_vrijheid_ontnomen | false |
      | onttrekt_zich_aan_vrijheidsstraf | false |
      | woont_niet_in_nederland | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt | false |
      | is_overleden | false |
      | is_uitreiziger | false |
      | arbeidskundig_onderzoek_verricht | false |
      | datum_aanvang_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | datum_einde_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | niet_in_staat_tot_eigen_of_passende_arbeid_bij_eigen_werkgever | false |
      | heeft_belemmering_bij_onderwijs_door_ziekte_of_gebrek | false |
      | aanvraag_arbeidsondersteuning_wajong_ingediend | true |
      | is_jonggehandicapte_hoofdstuk_2_wajong | true |
      | verdiencapaciteit_wajong_percentage_maatmaninkomen | 70 |
      | is_uitsluitingsgrond_2_11_wajong_van_toepassing | false |
      | datum_aanvraag_arbeidsondersteuning_wajong | 2014-06-02 |
      | is_volledig_en_duurzaam_arbeidsongeschikt_wajong | false |
      | recht_op_arbeidsondersteuning_herleeft_2_17 | false |
      | had_of_heeft_wajong_arbeidsongeschiktheidsuitkering | false |
      | datum_ontstaan_recht_wajong | 2014-09-22 |
      | is_wsw_werknemer | false |
      | had_wsw_dienstbetrekking_of_indicatie_voorafgaand | false |
      | is_uitgesloten_beschut_werk_pwet_10b | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | is_wsw_geindiceerd_of_oude_indicatie | false |
      | heeft_wajong_arbeidsondersteuning_of_uitkering | true |
      | heeft_wajong_duurzaam_geen_mogelijkheden | false |
      | verricht_arbeid_in_dienstbetrekking | true |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden | false |
      | is_jonggehandicapt_uwv_oordeel_lid_2 | false |
      | datum_eerste_opname_doelgroepregister | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2 | false |
      | registratie_nog_niet_geeindigd | true |
      | behoort_tot_doelgroep_lks | false |
      | kan_minimumloon_niet_verdienen | true |
      | datum_aanvraag_lks | null |
      | datum_einde_deelname_onderwijs_lid_2_a | null |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false |
      | is_wsw_dienstbetrekking | false |
      | loonwaarde_percentage | 70 |
      | overeengekomen_arbeidsduur_uren_per_week | 32 |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | dienstbetrekking_voortgezet_na_vaststelling_wia_recht | false |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verricht_arbeid_in_wsw_dienstbetrekking_artikel_2 | false |
      | loon_referteperiode_eurocent | 0 |
      | uitbetaalde_vakantiebijslag_referteperiode_eurocent | 0 |
      | opgebouwde_vakantiebijslag_referteperiode_eurocent | 0 |
      | dienstbetrekking_aangevangen_na_aanvang_referteperiode | true |
      | aantal_dagloondagen_sinds_aanvang_dienstbetrekking | null |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan | false |
      | dienstbetrekking_is_tot_stand_gekomen | false |
      | college_heeft_loonwaarde_vastgesteld | false |
      | vaststelling_loonwaarde_blijft_achterwege | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | einddatum_tijdvak_lid_1_b | null |
      | wsw_subsidiebedrag_per_werkdag_eurocent | null |
      | datum_voldaan_aan_lid_1 | 2014-06-02 |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "heeft_recht_op_wia_uitkering" of "ziektewet"
    Then the execution succeeds
    And output "heeft_recht_op_wia_uitkering" is false
    # Lid 2 onderdeel e (met lid 11 en 12) telt alleen de gronden a, d, e en f
    # van Wfsv 38b lid 1, lid 2 en lid 6. Sadee staat in het doelgroepregister
    # via onderdeel c (Wajong) en valt daarom onder lid 2 onderdeel a, niet e.

  Scenario: Sadee krijgt no-risk polis als Wajonger op banenafspraakregister (uitkomst voldoet_aan_lid_1)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990100 |
      | geboortedatum | 1996-05-15 |
      | datum_aanvang_dienstbetrekking | 2024-01-01 |
      | is_verzekerde_wia | true |
      | is_ziek_geworden_wia | false |
      | eerste_dag_wachttijd_wia | 1900-01-01 |
      | verdiencapaciteit_percentage_maatmaninkomen | 100 |
      | is_medisch_duurzaam_wia | false |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7 | false |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog | false |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog | false |
      | is_rechtens_vrijheid_ontnomen | false |
      | onttrekt_zich_aan_vrijheidsstraf | false |
      | woont_niet_in_nederland | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt | false |
      | is_overleden | false |
      | is_uitreiziger | false |
      | arbeidskundig_onderzoek_verricht | false |
      | datum_aanvang_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | datum_einde_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | niet_in_staat_tot_eigen_of_passende_arbeid_bij_eigen_werkgever | false |
      | heeft_belemmering_bij_onderwijs_door_ziekte_of_gebrek | false |
      | aanvraag_arbeidsondersteuning_wajong_ingediend | true |
      | is_jonggehandicapte_hoofdstuk_2_wajong | true |
      | verdiencapaciteit_wajong_percentage_maatmaninkomen | 70 |
      | is_uitsluitingsgrond_2_11_wajong_van_toepassing | false |
      | datum_aanvraag_arbeidsondersteuning_wajong | 2014-06-02 |
      | is_volledig_en_duurzaam_arbeidsongeschikt_wajong | false |
      | recht_op_arbeidsondersteuning_herleeft_2_17 | false |
      | had_of_heeft_wajong_arbeidsongeschiktheidsuitkering | false |
      | datum_ontstaan_recht_wajong | 2014-09-22 |
      | is_wsw_werknemer | false |
      | had_wsw_dienstbetrekking_of_indicatie_voorafgaand | false |
      | is_uitgesloten_beschut_werk_pwet_10b | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | is_wsw_geindiceerd_of_oude_indicatie | false |
      | heeft_wajong_arbeidsondersteuning_of_uitkering | true |
      | heeft_wajong_duurzaam_geen_mogelijkheden | false |
      | verricht_arbeid_in_dienstbetrekking | true |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden | false |
      | is_jonggehandicapt_uwv_oordeel_lid_2 | false |
      | datum_eerste_opname_doelgroepregister | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2 | false |
      | registratie_nog_niet_geeindigd | true |
      | behoort_tot_doelgroep_lks | false |
      | kan_minimumloon_niet_verdienen | true |
      | datum_aanvraag_lks | null |
      | datum_einde_deelname_onderwijs_lid_2_a | null |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false |
      | is_wsw_dienstbetrekking | false |
      | loonwaarde_percentage | 70 |
      | overeengekomen_arbeidsduur_uren_per_week | 32 |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | dienstbetrekking_voortgezet_na_vaststelling_wia_recht | false |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verricht_arbeid_in_wsw_dienstbetrekking_artikel_2 | false |
      | loon_referteperiode_eurocent | 0 |
      | uitbetaalde_vakantiebijslag_referteperiode_eurocent | 0 |
      | opgebouwde_vakantiebijslag_referteperiode_eurocent | 0 |
      | dienstbetrekking_aangevangen_na_aanvang_referteperiode | true |
      | aantal_dagloondagen_sinds_aanvang_dienstbetrekking | null |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan | false |
      | dienstbetrekking_is_tot_stand_gekomen | false |
      | college_heeft_loonwaarde_vastgesteld | false |
      | vaststelling_loonwaarde_blijft_achterwege | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | einddatum_tijdvak_lid_1_b | null |
      | wsw_subsidiebedrag_per_werkdag_eurocent | null |
      | datum_voldaan_aan_lid_1 | 2014-06-02 |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_lid_1" of "ziektewet"
    Then the execution succeeds
    And output "voldoet_aan_lid_1" is false
    # Lid 2 onderdeel e (met lid 11 en 12) telt alleen de gronden a, d, e en f
    # van Wfsv 38b lid 1, lid 2 en lid 6. Sadee staat in het doelgroepregister
    # via onderdeel c (Wajong) en valt daarom onder lid 2 onderdeel a, niet e.

  Scenario: Sadee krijgt no-risk polis als Wajonger op banenafspraakregister (uitkomst voldoet_aan_lid_2_a)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990100 |
      | geboortedatum | 1996-05-15 |
      | datum_aanvang_dienstbetrekking | 2024-01-01 |
      | is_verzekerde_wia | true |
      | is_ziek_geworden_wia | false |
      | eerste_dag_wachttijd_wia | 1900-01-01 |
      | verdiencapaciteit_percentage_maatmaninkomen | 100 |
      | is_medisch_duurzaam_wia | false |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7 | false |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog | false |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog | false |
      | is_rechtens_vrijheid_ontnomen | false |
      | onttrekt_zich_aan_vrijheidsstraf | false |
      | woont_niet_in_nederland | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt | false |
      | is_overleden | false |
      | is_uitreiziger | false |
      | arbeidskundig_onderzoek_verricht | false |
      | datum_aanvang_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | datum_einde_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | niet_in_staat_tot_eigen_of_passende_arbeid_bij_eigen_werkgever | false |
      | heeft_belemmering_bij_onderwijs_door_ziekte_of_gebrek | false |
      | aanvraag_arbeidsondersteuning_wajong_ingediend | true |
      | is_jonggehandicapte_hoofdstuk_2_wajong | true |
      | verdiencapaciteit_wajong_percentage_maatmaninkomen | 70 |
      | is_uitsluitingsgrond_2_11_wajong_van_toepassing | false |
      | datum_aanvraag_arbeidsondersteuning_wajong | 2014-06-02 |
      | is_volledig_en_duurzaam_arbeidsongeschikt_wajong | false |
      | recht_op_arbeidsondersteuning_herleeft_2_17 | false |
      | had_of_heeft_wajong_arbeidsongeschiktheidsuitkering | false |
      | datum_ontstaan_recht_wajong | 2014-09-22 |
      | is_wsw_werknemer | false |
      | had_wsw_dienstbetrekking_of_indicatie_voorafgaand | false |
      | is_uitgesloten_beschut_werk_pwet_10b | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | is_wsw_geindiceerd_of_oude_indicatie | false |
      | heeft_wajong_arbeidsondersteuning_of_uitkering | true |
      | heeft_wajong_duurzaam_geen_mogelijkheden | false |
      | verricht_arbeid_in_dienstbetrekking | true |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden | false |
      | is_jonggehandicapt_uwv_oordeel_lid_2 | false |
      | datum_eerste_opname_doelgroepregister | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2 | false |
      | registratie_nog_niet_geeindigd | true |
      | behoort_tot_doelgroep_lks | false |
      | kan_minimumloon_niet_verdienen | true |
      | datum_aanvraag_lks | null |
      | datum_einde_deelname_onderwijs_lid_2_a | null |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false |
      | is_wsw_dienstbetrekking | false |
      | loonwaarde_percentage | 70 |
      | overeengekomen_arbeidsduur_uren_per_week | 32 |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | dienstbetrekking_voortgezet_na_vaststelling_wia_recht | false |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verricht_arbeid_in_wsw_dienstbetrekking_artikel_2 | false |
      | loon_referteperiode_eurocent | 0 |
      | uitbetaalde_vakantiebijslag_referteperiode_eurocent | 0 |
      | opgebouwde_vakantiebijslag_referteperiode_eurocent | 0 |
      | dienstbetrekking_aangevangen_na_aanvang_referteperiode | true |
      | aantal_dagloondagen_sinds_aanvang_dienstbetrekking | null |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan | false |
      | dienstbetrekking_is_tot_stand_gekomen | false |
      | college_heeft_loonwaarde_vastgesteld | false |
      | vaststelling_loonwaarde_blijft_achterwege | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | einddatum_tijdvak_lid_1_b | null |
      | wsw_subsidiebedrag_per_werkdag_eurocent | null |
      | datum_voldaan_aan_lid_1 | 2014-06-02 |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_lid_2_a" of "ziektewet"
    Then the execution succeeds
    And output "voldoet_aan_lid_2_a" is true
    # Lid 2 onderdeel e (met lid 11 en 12) telt alleen de gronden a, d, e en f
    # van Wfsv 38b lid 1, lid 2 en lid 6. Sadee staat in het doelgroepregister
    # via onderdeel c (Wajong) en valt daarom onder lid 2 onderdeel a, niet e.

  Scenario: Sadee krijgt no-risk polis als Wajonger op banenafspraakregister (uitkomst voldoet_aan_lid_2_e)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990100 |
      | geboortedatum | 1996-05-15 |
      | datum_aanvang_dienstbetrekking | 2024-01-01 |
      | is_verzekerde_wia | true |
      | is_ziek_geworden_wia | false |
      | eerste_dag_wachttijd_wia | 1900-01-01 |
      | verdiencapaciteit_percentage_maatmaninkomen | 100 |
      | is_medisch_duurzaam_wia | false |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7 | false |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog | false |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog | false |
      | is_rechtens_vrijheid_ontnomen | false |
      | onttrekt_zich_aan_vrijheidsstraf | false |
      | woont_niet_in_nederland | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt | false |
      | is_overleden | false |
      | is_uitreiziger | false |
      | arbeidskundig_onderzoek_verricht | false |
      | datum_aanvang_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | datum_einde_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | niet_in_staat_tot_eigen_of_passende_arbeid_bij_eigen_werkgever | false |
      | heeft_belemmering_bij_onderwijs_door_ziekte_of_gebrek | false |
      | aanvraag_arbeidsondersteuning_wajong_ingediend | true |
      | is_jonggehandicapte_hoofdstuk_2_wajong | true |
      | verdiencapaciteit_wajong_percentage_maatmaninkomen | 70 |
      | is_uitsluitingsgrond_2_11_wajong_van_toepassing | false |
      | datum_aanvraag_arbeidsondersteuning_wajong | 2014-06-02 |
      | is_volledig_en_duurzaam_arbeidsongeschikt_wajong | false |
      | recht_op_arbeidsondersteuning_herleeft_2_17 | false |
      | had_of_heeft_wajong_arbeidsongeschiktheidsuitkering | false |
      | datum_ontstaan_recht_wajong | 2014-09-22 |
      | is_wsw_werknemer | false |
      | had_wsw_dienstbetrekking_of_indicatie_voorafgaand | false |
      | is_uitgesloten_beschut_werk_pwet_10b | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | is_wsw_geindiceerd_of_oude_indicatie | false |
      | heeft_wajong_arbeidsondersteuning_of_uitkering | true |
      | heeft_wajong_duurzaam_geen_mogelijkheden | false |
      | verricht_arbeid_in_dienstbetrekking | true |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden | false |
      | is_jonggehandicapt_uwv_oordeel_lid_2 | false |
      | datum_eerste_opname_doelgroepregister | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2 | false |
      | registratie_nog_niet_geeindigd | true |
      | behoort_tot_doelgroep_lks | false |
      | kan_minimumloon_niet_verdienen | true |
      | datum_aanvraag_lks | null |
      | datum_einde_deelname_onderwijs_lid_2_a | null |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false |
      | is_wsw_dienstbetrekking | false |
      | loonwaarde_percentage | 70 |
      | overeengekomen_arbeidsduur_uren_per_week | 32 |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | dienstbetrekking_voortgezet_na_vaststelling_wia_recht | false |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verricht_arbeid_in_wsw_dienstbetrekking_artikel_2 | false |
      | loon_referteperiode_eurocent | 0 |
      | uitbetaalde_vakantiebijslag_referteperiode_eurocent | 0 |
      | opgebouwde_vakantiebijslag_referteperiode_eurocent | 0 |
      | dienstbetrekking_aangevangen_na_aanvang_referteperiode | true |
      | aantal_dagloondagen_sinds_aanvang_dienstbetrekking | null |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan | false |
      | dienstbetrekking_is_tot_stand_gekomen | false |
      | college_heeft_loonwaarde_vastgesteld | false |
      | vaststelling_loonwaarde_blijft_achterwege | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | einddatum_tijdvak_lid_1_b | null |
      | wsw_subsidiebedrag_per_werkdag_eurocent | null |
      | datum_voldaan_aan_lid_1 | 2014-06-02 |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_lid_2_e" of "ziektewet"
    Then the execution succeeds
    # Lid 2 onderdeel e (met lid 11 en 12) telt alleen de gronden a, d, e en f
    # van Wfsv 38b lid 1, lid 2 en lid 6. Sadee staat in het doelgroepregister
    # via onderdeel c (Wajong) en valt daarom onder lid 2 onderdeel a, niet e.
    And output "voldoet_aan_lid_2_e" is false

  Scenario: Sadee krijgt no-risk polis als Wajonger op banenafspraakregister (uitkomst voldoet_aan_lid_2_f)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990100 |
      | geboortedatum | 1996-05-15 |
      | datum_aanvang_dienstbetrekking | 2024-01-01 |
      | is_verzekerde_wia | true |
      | is_ziek_geworden_wia | false |
      | eerste_dag_wachttijd_wia | 1900-01-01 |
      | verdiencapaciteit_percentage_maatmaninkomen | 100 |
      | is_medisch_duurzaam_wia | false |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7 | false |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog | false |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog | false |
      | is_rechtens_vrijheid_ontnomen | false |
      | onttrekt_zich_aan_vrijheidsstraf | false |
      | woont_niet_in_nederland | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt | false |
      | is_overleden | false |
      | is_uitreiziger | false |
      | arbeidskundig_onderzoek_verricht | false |
      | datum_aanvang_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | datum_einde_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | niet_in_staat_tot_eigen_of_passende_arbeid_bij_eigen_werkgever | false |
      | heeft_belemmering_bij_onderwijs_door_ziekte_of_gebrek | false |
      | aanvraag_arbeidsondersteuning_wajong_ingediend | true |
      | is_jonggehandicapte_hoofdstuk_2_wajong | true |
      | verdiencapaciteit_wajong_percentage_maatmaninkomen | 70 |
      | is_uitsluitingsgrond_2_11_wajong_van_toepassing | false |
      | datum_aanvraag_arbeidsondersteuning_wajong | 2014-06-02 |
      | is_volledig_en_duurzaam_arbeidsongeschikt_wajong | false |
      | recht_op_arbeidsondersteuning_herleeft_2_17 | false |
      | had_of_heeft_wajong_arbeidsongeschiktheidsuitkering | false |
      | datum_ontstaan_recht_wajong | 2014-09-22 |
      | is_wsw_werknemer | false |
      | had_wsw_dienstbetrekking_of_indicatie_voorafgaand | false |
      | is_uitgesloten_beschut_werk_pwet_10b | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | is_wsw_geindiceerd_of_oude_indicatie | false |
      | heeft_wajong_arbeidsondersteuning_of_uitkering | true |
      | heeft_wajong_duurzaam_geen_mogelijkheden | false |
      | verricht_arbeid_in_dienstbetrekking | true |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden | false |
      | is_jonggehandicapt_uwv_oordeel_lid_2 | false |
      | datum_eerste_opname_doelgroepregister | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2 | false |
      | registratie_nog_niet_geeindigd | true |
      | behoort_tot_doelgroep_lks | false |
      | kan_minimumloon_niet_verdienen | true |
      | datum_aanvraag_lks | null |
      | datum_einde_deelname_onderwijs_lid_2_a | null |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false |
      | is_wsw_dienstbetrekking | false |
      | loonwaarde_percentage | 70 |
      | overeengekomen_arbeidsduur_uren_per_week | 32 |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | dienstbetrekking_voortgezet_na_vaststelling_wia_recht | false |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verricht_arbeid_in_wsw_dienstbetrekking_artikel_2 | false |
      | loon_referteperiode_eurocent | 0 |
      | uitbetaalde_vakantiebijslag_referteperiode_eurocent | 0 |
      | opgebouwde_vakantiebijslag_referteperiode_eurocent | 0 |
      | dienstbetrekking_aangevangen_na_aanvang_referteperiode | true |
      | aantal_dagloondagen_sinds_aanvang_dienstbetrekking | null |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan | false |
      | dienstbetrekking_is_tot_stand_gekomen | false |
      | college_heeft_loonwaarde_vastgesteld | false |
      | vaststelling_loonwaarde_blijft_achterwege | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | einddatum_tijdvak_lid_1_b | null |
      | wsw_subsidiebedrag_per_werkdag_eurocent | null |
      | datum_voldaan_aan_lid_1 | 2014-06-02 |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_lid_2_f" of "ziektewet"
    Then the execution succeeds
    # Lid 2 onderdeel e (met lid 11 en 12) telt alleen de gronden a, d, e en f
    # van Wfsv 38b lid 1, lid 2 en lid 6. Sadee staat in het doelgroepregister
    # via onderdeel c (Wajong) en valt daarom onder lid 2 onderdeel a, niet e.
    And output "voldoet_aan_lid_2_f" is false

  Scenario: Sadee krijgt no-risk polis als Wajonger op banenafspraakregister (uitkomst voldoet_aan_lid_2)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990100 |
      | geboortedatum | 1996-05-15 |
      | datum_aanvang_dienstbetrekking | 2024-01-01 |
      | is_verzekerde_wia | true |
      | is_ziek_geworden_wia | false |
      | eerste_dag_wachttijd_wia | 1900-01-01 |
      | verdiencapaciteit_percentage_maatmaninkomen | 100 |
      | is_medisch_duurzaam_wia | false |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7 | false |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog | false |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog | false |
      | is_rechtens_vrijheid_ontnomen | false |
      | onttrekt_zich_aan_vrijheidsstraf | false |
      | woont_niet_in_nederland | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt | false |
      | is_overleden | false |
      | is_uitreiziger | false |
      | arbeidskundig_onderzoek_verricht | false |
      | datum_aanvang_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | datum_einde_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | niet_in_staat_tot_eigen_of_passende_arbeid_bij_eigen_werkgever | false |
      | heeft_belemmering_bij_onderwijs_door_ziekte_of_gebrek | false |
      | aanvraag_arbeidsondersteuning_wajong_ingediend | true |
      | is_jonggehandicapte_hoofdstuk_2_wajong | true |
      | verdiencapaciteit_wajong_percentage_maatmaninkomen | 70 |
      | is_uitsluitingsgrond_2_11_wajong_van_toepassing | false |
      | datum_aanvraag_arbeidsondersteuning_wajong | 2014-06-02 |
      | is_volledig_en_duurzaam_arbeidsongeschikt_wajong | false |
      | recht_op_arbeidsondersteuning_herleeft_2_17 | false |
      | had_of_heeft_wajong_arbeidsongeschiktheidsuitkering | false |
      | datum_ontstaan_recht_wajong | 2014-09-22 |
      | is_wsw_werknemer | false |
      | had_wsw_dienstbetrekking_of_indicatie_voorafgaand | false |
      | is_uitgesloten_beschut_werk_pwet_10b | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | is_wsw_geindiceerd_of_oude_indicatie | false |
      | heeft_wajong_arbeidsondersteuning_of_uitkering | true |
      | heeft_wajong_duurzaam_geen_mogelijkheden | false |
      | verricht_arbeid_in_dienstbetrekking | true |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden | false |
      | is_jonggehandicapt_uwv_oordeel_lid_2 | false |
      | datum_eerste_opname_doelgroepregister | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2 | false |
      | registratie_nog_niet_geeindigd | true |
      | behoort_tot_doelgroep_lks | false |
      | kan_minimumloon_niet_verdienen | true |
      | datum_aanvraag_lks | null |
      | datum_einde_deelname_onderwijs_lid_2_a | null |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false |
      | is_wsw_dienstbetrekking | false |
      | loonwaarde_percentage | 70 |
      | overeengekomen_arbeidsduur_uren_per_week | 32 |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | dienstbetrekking_voortgezet_na_vaststelling_wia_recht | false |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verricht_arbeid_in_wsw_dienstbetrekking_artikel_2 | false |
      | loon_referteperiode_eurocent | 0 |
      | uitbetaalde_vakantiebijslag_referteperiode_eurocent | 0 |
      | opgebouwde_vakantiebijslag_referteperiode_eurocent | 0 |
      | dienstbetrekking_aangevangen_na_aanvang_referteperiode | true |
      | aantal_dagloondagen_sinds_aanvang_dienstbetrekking | null |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan | false |
      | dienstbetrekking_is_tot_stand_gekomen | false |
      | college_heeft_loonwaarde_vastgesteld | false |
      | vaststelling_loonwaarde_blijft_achterwege | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | einddatum_tijdvak_lid_1_b | null |
      | wsw_subsidiebedrag_per_werkdag_eurocent | null |
      | datum_voldaan_aan_lid_1 | 2014-06-02 |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "voldoet_aan_lid_2" of "ziektewet"
    Then the execution succeeds
    # Lid 2 onderdeel e (met lid 11 en 12) telt alleen de gronden a, d, e en f
    # van Wfsv 38b lid 1, lid 2 en lid 6. Sadee staat in het doelgroepregister
    # via onderdeel c (Wajong) en valt daarom onder lid 2 onderdeel a, niet e.
    And output "voldoet_aan_lid_2" is true

  Scenario: Sadee krijgt no-risk polis als Wajonger op banenafspraakregister (uitkomst heeft_recht_op_no_risk_polis)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990100 |
      | geboortedatum | 1996-05-15 |
      | datum_aanvang_dienstbetrekking | 2024-01-01 |
      | is_verzekerde_wia | true |
      | is_ziek_geworden_wia | false |
      | eerste_dag_wachttijd_wia | 1900-01-01 |
      | verdiencapaciteit_percentage_maatmaninkomen | 100 |
      | is_medisch_duurzaam_wia | false |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7 | false |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog | false |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog | false |
      | is_rechtens_vrijheid_ontnomen | false |
      | onttrekt_zich_aan_vrijheidsstraf | false |
      | woont_niet_in_nederland | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt | false |
      | is_overleden | false |
      | is_uitreiziger | false |
      | arbeidskundig_onderzoek_verricht | false |
      | datum_aanvang_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | datum_einde_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | niet_in_staat_tot_eigen_of_passende_arbeid_bij_eigen_werkgever | false |
      | heeft_belemmering_bij_onderwijs_door_ziekte_of_gebrek | false |
      | aanvraag_arbeidsondersteuning_wajong_ingediend | true |
      | is_jonggehandicapte_hoofdstuk_2_wajong | true |
      | verdiencapaciteit_wajong_percentage_maatmaninkomen | 70 |
      | is_uitsluitingsgrond_2_11_wajong_van_toepassing | false |
      | datum_aanvraag_arbeidsondersteuning_wajong | 2014-06-02 |
      | is_volledig_en_duurzaam_arbeidsongeschikt_wajong | false |
      | recht_op_arbeidsondersteuning_herleeft_2_17 | false |
      | had_of_heeft_wajong_arbeidsongeschiktheidsuitkering | false |
      | datum_ontstaan_recht_wajong | 2014-09-22 |
      | is_wsw_werknemer | false |
      | had_wsw_dienstbetrekking_of_indicatie_voorafgaand | false |
      | is_uitgesloten_beschut_werk_pwet_10b | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | is_wsw_geindiceerd_of_oude_indicatie | false |
      | heeft_wajong_arbeidsondersteuning_of_uitkering | true |
      | heeft_wajong_duurzaam_geen_mogelijkheden | false |
      | verricht_arbeid_in_dienstbetrekking | true |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden | false |
      | is_jonggehandicapt_uwv_oordeel_lid_2 | false |
      | datum_eerste_opname_doelgroepregister | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2 | false |
      | registratie_nog_niet_geeindigd | true |
      | behoort_tot_doelgroep_lks | false |
      | kan_minimumloon_niet_verdienen | true |
      | datum_aanvraag_lks | null |
      | datum_einde_deelname_onderwijs_lid_2_a | null |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false |
      | is_wsw_dienstbetrekking | false |
      | loonwaarde_percentage | 70 |
      | overeengekomen_arbeidsduur_uren_per_week | 32 |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | dienstbetrekking_voortgezet_na_vaststelling_wia_recht | false |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verricht_arbeid_in_wsw_dienstbetrekking_artikel_2 | false |
      | loon_referteperiode_eurocent | 0 |
      | uitbetaalde_vakantiebijslag_referteperiode_eurocent | 0 |
      | opgebouwde_vakantiebijslag_referteperiode_eurocent | 0 |
      | dienstbetrekking_aangevangen_na_aanvang_referteperiode | true |
      | aantal_dagloondagen_sinds_aanvang_dienstbetrekking | null |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan | false |
      | dienstbetrekking_is_tot_stand_gekomen | false |
      | college_heeft_loonwaarde_vastgesteld | false |
      | vaststelling_loonwaarde_blijft_achterwege | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | einddatum_tijdvak_lid_1_b | null |
      | wsw_subsidiebedrag_per_werkdag_eurocent | null |
      | datum_voldaan_aan_lid_1 | 2014-06-02 |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "heeft_recht_op_no_risk_polis" of "ziektewet"
    Then the execution succeeds
    # Lid 2 onderdeel e (met lid 11 en 12) telt alleen de gronden a, d, e en f
    # van Wfsv 38b lid 1, lid 2 en lid 6. Sadee staat in het doelgroepregister
    # via onderdeel c (Wajong) en valt daarom onder lid 2 onderdeel a, niet e.
    And output "heeft_recht_op_no_risk_polis" is true

  Scenario: Sadee krijgt no-risk polis als Wajonger op banenafspraakregister (uitkomst duur_no_risk_polis_jaren)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn | 999990100 |
      | geboortedatum | 1996-05-15 |
      | datum_aanvang_dienstbetrekking | 2024-01-01 |
      | is_verzekerde_wia | true |
      | is_ziek_geworden_wia | false |
      | eerste_dag_wachttijd_wia | 1900-01-01 |
      | verdiencapaciteit_percentage_maatmaninkomen | 100 |
      | is_medisch_duurzaam_wia | false |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7 | false |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog | false |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog | false |
      | is_rechtens_vrijheid_ontnomen | false |
      | onttrekt_zich_aan_vrijheidsstraf | false |
      | woont_niet_in_nederland | false |
      | heeft_pensioengerechtigde_leeftijd_bereikt | false |
      | is_overleden | false |
      | is_uitreiziger | false |
      | arbeidskundig_onderzoek_verricht | false |
      | datum_aanvang_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | datum_einde_dienstbetrekking_andere_werkgever_lid_1_b_2 | null |
      | niet_in_staat_tot_eigen_of_passende_arbeid_bij_eigen_werkgever | false |
      | heeft_belemmering_bij_onderwijs_door_ziekte_of_gebrek | false |
      | aanvraag_arbeidsondersteuning_wajong_ingediend | true |
      | is_jonggehandicapte_hoofdstuk_2_wajong | true |
      | verdiencapaciteit_wajong_percentage_maatmaninkomen | 70 |
      | is_uitsluitingsgrond_2_11_wajong_van_toepassing | false |
      | datum_aanvraag_arbeidsondersteuning_wajong | 2014-06-02 |
      | is_volledig_en_duurzaam_arbeidsongeschikt_wajong | false |
      | recht_op_arbeidsondersteuning_herleeft_2_17 | false |
      | had_of_heeft_wajong_arbeidsongeschiktheidsuitkering | false |
      | datum_ontstaan_recht_wajong | 2014-09-22 |
      | is_wsw_werknemer | false |
      | had_wsw_dienstbetrekking_of_indicatie_voorafgaand | false |
      | is_uitgesloten_beschut_werk_pwet_10b | false |
      | is_pwet_toegeleid_of_lks_lid_2 | false |
      | uwv_heeft_op_verzoek_college_vastgesteld_niet_in_staat_minimumloon | false |
      | college_heeft_loonwaarde_vastgesteld_conform_10d | false |
      | is_wsw_geindiceerd_of_oude_indicatie | false |
      | heeft_wajong_arbeidsondersteuning_of_uitkering | true |
      | heeft_wajong_duurzaam_geen_mogelijkheden | false |
      | verricht_arbeid_in_dienstbetrekking | true |
      | is_pwet_toegeleid_naar_dienstbetrekking | false |
      | uwv_heeft_op_eigen_verzoek_vastgesteld_niet_in_staat_minimumloon | false |
      | laatste_dag_persoon_lid_1_b_of_c | null |
      | was_lid_1_c_en_nu_wajong_duurzaam_geen_mogelijkheden | false |
      | is_jonggehandicapt_uwv_oordeel_lid_2 | false |
      | datum_eerste_opname_doelgroepregister | 2023-09-12 |
      | was_arbeidsbeperkte_lid_1_of_2 | false |
      | registratie_nog_niet_geeindigd | true |
      | behoort_tot_doelgroep_lks | false |
      | kan_minimumloon_niet_verdienen | true |
      | datum_aanvraag_lks | null |
      | datum_einde_deelname_onderwijs_lid_2_a | null |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false |
      | is_wsw_dienstbetrekking | false |
      | loonwaarde_percentage | 70 |
      | overeengekomen_arbeidsduur_uren_per_week | 32 |
      | behoort_tot_doelgroep_10b_lid_1 | false |
      | heeft_dienstbetrekking_beschut_werk | false |
      | dienstbetrekking_voortgezet_na_vaststelling_wia_recht | false |
      | heeft_wia_uitkering_hoofdstuk_6 | false |
      | experiment_instrument_82a_suwi_ingezet | false |
      | verricht_arbeid_in_wsw_dienstbetrekking_artikel_2 | false |
      | loon_referteperiode_eurocent | 0 |
      | uitbetaalde_vakantiebijslag_referteperiode_eurocent | 0 |
      | opgebouwde_vakantiebijslag_referteperiode_eurocent | 0 |
      | dienstbetrekking_aangevangen_na_aanvang_referteperiode | true |
      | aantal_dagloondagen_sinds_aanvang_dienstbetrekking | null |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan | false |
      | dienstbetrekking_is_tot_stand_gekomen | false |
      | college_heeft_loonwaarde_vastgesteld | false |
      | vaststelling_loonwaarde_blijft_achterwege | false |
      | aantal_gerealiseerde_dienstbetrekkingen_beschut_werk | null |
      | einddatum_tijdvak_lid_1_b | null |
      | wsw_subsidiebedrag_per_werkdag_eurocent | null |
      | datum_voldaan_aan_lid_1 | 2014-06-02 |
      | komt_uit_voortgezet_speciaal_onderwijs | false |
      | komt_uit_praktijkonderwijs | false |
      | heeft_zich_schriftelijk_gemeld_bij_uwv | false |
      | heeft_duurzaam_geen_mogelijkheden_arbeidsparticipatie | false |
      | ontvangt_voorziening_wia_35_lid_2 | false |
      | ontvangt_voorziening_pwet_10 | false |
      | verzoek_van_college_of_eigen_aanvraag | false |
    When I evaluate "duur_no_risk_polis_jaren" of "ziektewet"
    Then the execution succeeds
    # Lid 2 onderdeel e (met lid 11 en 12) telt alleen de gronden a, d, e en f
    # van Wfsv 38b lid 1, lid 2 en lid 6. Sadee staat in het doelgroepregister
    # via onderdeel c (Wajong) en valt daarom onder lid 2 onderdeel a, niet e.
    And output "duur_no_risk_polis_jaren" equals -1
