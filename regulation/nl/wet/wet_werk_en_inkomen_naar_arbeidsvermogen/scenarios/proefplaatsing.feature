Feature: Proefplaatsing met behoud van WIA-uitkering (Wet WIA art. 37)
  Als UWV-uitvoerder of eigenrisicodrager
  Wil ik weten of een gedeeltelijk arbeidsgeschikte op een proefplaats
  mag werken en wat dat voor zijn verplichtingen betekent
  Zodat het Financieel CV proefplaatsing niet als WW-only instrument toont

  # Toegevoegd 2026-09-02 na juristfeedback op de Koen-en-Sadee-doorloop.
  # Bevinding: proefplaatsing werd alleen aan WW art. 76a getoetst,
  # terwijl de figuur ook in Wet WIA art. 37, Wajong art. 2:24 en Pwet
  # art. 8a lid 2 onderdeel d staat. De voorwaarden van lid 2 zijn
  # woordelijk gelijk aan WW art. 76a lid 3 en Wajong art. 2:24 lid 3;
  # de duur is met zes maanden ook gelijk. Het verschil zit elders:
  #
  #   - lid 1 belegt de toestemming bij UWV *of* de eigenrisicodrager,
  #     zonder criterium om te bepalen wie beslist
  #   - lid 4 schort de plicht om passende arbeid te verkrijgen op
  #     (art. 30 lid 1 onderdeel b), waar de WW het uitkeringsrecht
  #     laat doorlopen en de Wajong de arbeidsondersteuning
  #
  # Het WGA-recht uit lid 1 komt uit artikel 54 (sinds 25 oktober 2026 via
  # source, niet meer als losse vlag). Persona in de positieve scenario's:
  # Fatma (999990200) uit recht_op_uitkering.feature, ziek sinds 1 maart
  # 2024, 50% verdiencapaciteit, wachttijd verstreken, geen
  # uitsluitingsgrond.

  Scenario: WIA-gerechtigde mag op proefplaats als lid 2 cumulatief is vervuld (uitkomst heeft_recht_op_wga_uitkering)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                     | 999990200  |
      | is_verzekerde_wia                                       | true       |
      | is_ziek_geworden                                        | true       |
      | eerste_dag_wachttijd                                    | 2024-03-01 |
      | verdiencapaciteit_percentage_maatmaninkomen             | 50         |
      | is_medisch_duurzaam                                     | false      |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7               | false      |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false      |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog        | false      |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog           | false      |
      | is_rechtens_vrijheid_ontnomen                           | false      |
      | onttrekt_zich_aan_vrijheidsstraf                        | false      |
      | woont_niet_in_nederland                                 | false      |
      | heeft_pensioengerechtigde_leeftijd_bereikt              | false      |
      | is_overleden                                            | false      |
      | is_uitreiziger                                          | false      |
      | in_staat_tot_werkzaamheden                              | true       |
      | aansprakelijkheidsverzekering_aanwezig                  | true       |
      | niet_eerder_proefplaatsing_zelfde_werkgever             | true       |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden          | true       |
    When I evaluate "heeft_recht_op_wga_uitkering" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "heeft_recht_op_wga_uitkering" is true

  Scenario: WIA-gerechtigde mag op proefplaats als lid 2 cumulatief is vervuld (uitkomst voldoet_aan_lid_2_voorwaarden)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                     | 999990200  |
      | is_verzekerde_wia                                       | true       |
      | is_ziek_geworden                                        | true       |
      | eerste_dag_wachttijd                                    | 2024-03-01 |
      | verdiencapaciteit_percentage_maatmaninkomen             | 50         |
      | is_medisch_duurzaam                                     | false      |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7               | false      |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false      |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog        | false      |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog           | false      |
      | is_rechtens_vrijheid_ontnomen                           | false      |
      | onttrekt_zich_aan_vrijheidsstraf                        | false      |
      | woont_niet_in_nederland                                 | false      |
      | heeft_pensioengerechtigde_leeftijd_bereikt              | false      |
      | is_overleden                                            | false      |
      | is_uitreiziger                                          | false      |
      | in_staat_tot_werkzaamheden                              | true       |
      | aansprakelijkheidsverzekering_aanwezig                  | true       |
      | niet_eerder_proefplaatsing_zelfde_werkgever             | true       |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden          | true       |
    When I evaluate "voldoet_aan_lid_2_voorwaarden" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "voldoet_aan_lid_2_voorwaarden" is true

  Scenario: WIA-gerechtigde mag op proefplaats als lid 2 cumulatief is vervuld (uitkomst mag_proefplaatsing_aangaan)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                     | 999990200  |
      | is_verzekerde_wia                                       | true       |
      | is_ziek_geworden                                        | true       |
      | eerste_dag_wachttijd                                    | 2024-03-01 |
      | verdiencapaciteit_percentage_maatmaninkomen             | 50         |
      | is_medisch_duurzaam                                     | false      |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7               | false      |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false      |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog        | false      |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog           | false      |
      | is_rechtens_vrijheid_ontnomen                           | false      |
      | onttrekt_zich_aan_vrijheidsstraf                        | false      |
      | woont_niet_in_nederland                                 | false      |
      | heeft_pensioengerechtigde_leeftijd_bereikt              | false      |
      | is_overleden                                            | false      |
      | is_uitreiziger                                          | false      |
      | in_staat_tot_werkzaamheden                              | true       |
      | aansprakelijkheidsverzekering_aanwezig                  | true       |
      | niet_eerder_proefplaatsing_zelfde_werkgever             | true       |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden          | true       |
    When I evaluate "mag_proefplaatsing_aangaan" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "mag_proefplaatsing_aangaan" is true

  Scenario: WIA-gerechtigde mag op proefplaats als lid 2 cumulatief is vervuld (uitkomst max_duur_proefplaatsing_maanden)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                     | 999990200  |
      | is_verzekerde_wia                                       | true       |
      | is_ziek_geworden                                        | true       |
      | eerste_dag_wachttijd                                    | 2024-03-01 |
      | verdiencapaciteit_percentage_maatmaninkomen             | 50         |
      | is_medisch_duurzaam                                     | false      |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7               | false      |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false      |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog        | false      |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog           | false      |
      | is_rechtens_vrijheid_ontnomen                           | false      |
      | onttrekt_zich_aan_vrijheidsstraf                        | false      |
      | woont_niet_in_nederland                                 | false      |
      | heeft_pensioengerechtigde_leeftijd_bereikt              | false      |
      | is_overleden                                            | false      |
      | is_uitreiziger                                          | false      |
      | in_staat_tot_werkzaamheden                              | true       |
      | aansprakelijkheidsverzekering_aanwezig                  | true       |
      | niet_eerder_proefplaatsing_zelfde_werkgever             | true       |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden          | true       |
    When I evaluate "max_duur_proefplaatsing_maanden" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "max_duur_proefplaatsing_maanden" equals 6

  # Lid 4: gedurende de proefplaatsing vervalt de plicht passende arbeid
  # te verkrijgen. Dat is de WIA-eigen tegenprestatie voor het onbeloond
  # werken — de WW regelt op deze plaats het uitkeringsrecht, de Wajong
  # de arbeidsondersteuning.
  Scenario: Tijdens de proefplaatsing is de sollicitatieplicht opgeschort
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                     | 999990200  |
      | is_verzekerde_wia                                       | true       |
      | is_ziek_geworden                                        | true       |
      | eerste_dag_wachttijd                                    | 2024-03-01 |
      | verdiencapaciteit_percentage_maatmaninkomen             | 50         |
      | is_medisch_duurzaam                                     | false      |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7               | false      |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false      |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog        | false      |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog           | false      |
      | is_rechtens_vrijheid_ontnomen                           | false      |
      | onttrekt_zich_aan_vrijheidsstraf                        | false      |
      | woont_niet_in_nederland                                 | false      |
      | heeft_pensioengerechtigde_leeftijd_bereikt              | false      |
      | is_overleden                                            | false      |
      | is_uitreiziger                                          | false      |
      | in_staat_tot_werkzaamheden                              | true       |
      | aansprakelijkheidsverzekering_aanwezig                  | true       |
      | niet_eerder_proefplaatsing_zelfde_werkgever             | true       |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden          | true       |
    When I evaluate "sollicitatieplicht_opgeschort" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "sollicitatieplicht_opgeschort" is true

  # Zonder WIA-recht geen proefplaatsing via deze route. Voor wie uit de
  # WIA is gestroomd naar gemeentelijke ondersteuning (art. 35 lid 4.b,
  # Pwet art. 7 lid 1 a) loopt de proefplaatsing via Pwet art. 8a lid 2
  # onderdeel d, met een termijn van twee maanden in plaats van zes.
  # Persona hier (999990720): ziek sinds 6 januari 2025, zodat op de
  # peildatum de wachttijd van 104 weken nog loopt en het loon nog wordt
  # doorbetaald (artikel 54 lid 1 onderdeel a en artikel 43 onderdeel b).
  Scenario: Zonder WIA-recht geen proefplaatsing via artikel 37 (uitkomst heeft_recht_op_wga_uitkering)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                     | 999990720  |
      | is_verzekerde_wia                                       | true       |
      | is_ziek_geworden                                        | true       |
      | eerste_dag_wachttijd                                    | 2025-01-06 |
      | verdiencapaciteit_percentage_maatmaninkomen             | 50         |
      | is_medisch_duurzaam                                     | false      |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7               | false      |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false      |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog        | true       |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog           | false      |
      | is_rechtens_vrijheid_ontnomen                           | false      |
      | onttrekt_zich_aan_vrijheidsstraf                        | false      |
      | woont_niet_in_nederland                                 | false      |
      | heeft_pensioengerechtigde_leeftijd_bereikt              | false      |
      | is_overleden                                            | false      |
      | is_uitreiziger                                          | false      |
      | in_staat_tot_werkzaamheden                              | true       |
      | aansprakelijkheidsverzekering_aanwezig                  | true       |
      | niet_eerder_proefplaatsing_zelfde_werkgever             | true       |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden          | true       |
    When I evaluate "heeft_recht_op_wga_uitkering" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "heeft_recht_op_wga_uitkering" is false

  # Zonder WIA-recht geen proefplaatsing via deze route. Voor wie uit de
  # WIA is gestroomd naar gemeentelijke ondersteuning (art. 35 lid 4.b,
  # Pwet art. 7 lid 1 a) loopt de proefplaatsing via Pwet art. 8a lid 2
  # onderdeel d, met een termijn van twee maanden in plaats van zes.
  # Persona hier (999990720): ziek sinds 6 januari 2025, zodat op de
  # peildatum de wachttijd van 104 weken nog loopt en het loon nog wordt
  # doorbetaald (artikel 54 lid 1 onderdeel a en artikel 43 onderdeel b).
  Scenario: Zonder WIA-recht geen proefplaatsing via artikel 37 (uitkomst mag_proefplaatsing_aangaan)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                     | 999990720  |
      | is_verzekerde_wia                                       | true       |
      | is_ziek_geworden                                        | true       |
      | eerste_dag_wachttijd                                    | 2025-01-06 |
      | verdiencapaciteit_percentage_maatmaninkomen             | 50         |
      | is_medisch_duurzaam                                     | false      |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7               | false      |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false      |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog        | true       |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog           | false      |
      | is_rechtens_vrijheid_ontnomen                           | false      |
      | onttrekt_zich_aan_vrijheidsstraf                        | false      |
      | woont_niet_in_nederland                                 | false      |
      | heeft_pensioengerechtigde_leeftijd_bereikt              | false      |
      | is_overleden                                            | false      |
      | is_uitreiziger                                          | false      |
      | in_staat_tot_werkzaamheden                              | true       |
      | aansprakelijkheidsverzekering_aanwezig                  | true       |
      | niet_eerder_proefplaatsing_zelfde_werkgever             | true       |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden          | true       |
    When I evaluate "mag_proefplaatsing_aangaan" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "mag_proefplaatsing_aangaan" is false

  # Zonder WIA-recht geen proefplaatsing via deze route. Voor wie uit de
  # WIA is gestroomd naar gemeentelijke ondersteuning (art. 35 lid 4.b,
  # Pwet art. 7 lid 1 a) loopt de proefplaatsing via Pwet art. 8a lid 2
  # onderdeel d, met een termijn van twee maanden in plaats van zes.
  # Persona hier (999990720): ziek sinds 6 januari 2025, zodat op de
  # peildatum de wachttijd van 104 weken nog loopt en het loon nog wordt
  # doorbetaald (artikel 54 lid 1 onderdeel a en artikel 43 onderdeel b).
  Scenario: Zonder WIA-recht geen proefplaatsing via artikel 37 (uitkomst sollicitatieplicht_opgeschort)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                     | 999990720  |
      | is_verzekerde_wia                                       | true       |
      | is_ziek_geworden                                        | true       |
      | eerste_dag_wachttijd                                    | 2025-01-06 |
      | verdiencapaciteit_percentage_maatmaninkomen             | 50         |
      | is_medisch_duurzaam                                     | false      |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7               | false      |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false      |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog        | true       |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog           | false      |
      | is_rechtens_vrijheid_ontnomen                           | false      |
      | onttrekt_zich_aan_vrijheidsstraf                        | false      |
      | woont_niet_in_nederland                                 | false      |
      | heeft_pensioengerechtigde_leeftijd_bereikt              | false      |
      | is_overleden                                            | false      |
      | is_uitreiziger                                          | false      |
      | in_staat_tot_werkzaamheden                              | true       |
      | aansprakelijkheidsverzekering_aanwezig                  | true       |
      | niet_eerder_proefplaatsing_zelfde_werkgever             | true       |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden          | true       |
    When I evaluate "sollicitatieplicht_opgeschort" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "sollicitatieplicht_opgeschort" is false

  # Lid 2 is cumulatief: één ontbrekende voorwaarde blokkeert de
  # proefplaatsing. Herhaling bij dezelfde werkgever (onderdeel c) is de
  # meest voorkomende afwijzingsgrond in de uitvoering.
  Scenario: Eerdere proefplaatsing bij dezelfde werkgever blokkeert een tweede (uitkomst voldoet_aan_lid_2_voorwaarden)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                     | 999990200  |
      | is_verzekerde_wia                                       | true       |
      | is_ziek_geworden                                        | true       |
      | eerste_dag_wachttijd                                    | 2024-03-01 |
      | verdiencapaciteit_percentage_maatmaninkomen             | 50         |
      | is_medisch_duurzaam                                     | false      |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7               | false      |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false      |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog        | false      |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog           | false      |
      | is_rechtens_vrijheid_ontnomen                           | false      |
      | onttrekt_zich_aan_vrijheidsstraf                        | false      |
      | woont_niet_in_nederland                                 | false      |
      | heeft_pensioengerechtigde_leeftijd_bereikt              | false      |
      | is_overleden                                            | false      |
      | is_uitreiziger                                          | false      |
      | in_staat_tot_werkzaamheden                              | true       |
      | aansprakelijkheidsverzekering_aanwezig                  | true       |
      | niet_eerder_proefplaatsing_zelfde_werkgever             | false      |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden          | true       |
    When I evaluate "voldoet_aan_lid_2_voorwaarden" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "voldoet_aan_lid_2_voorwaarden" is false

  # Lid 2 is cumulatief: één ontbrekende voorwaarde blokkeert de
  # proefplaatsing. Herhaling bij dezelfde werkgever (onderdeel c) is de
  # meest voorkomende afwijzingsgrond in de uitvoering.
  Scenario: Eerdere proefplaatsing bij dezelfde werkgever blokkeert een tweede (uitkomst mag_proefplaatsing_aangaan)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                     | 999990200  |
      | is_verzekerde_wia                                       | true       |
      | is_ziek_geworden                                        | true       |
      | eerste_dag_wachttijd                                    | 2024-03-01 |
      | verdiencapaciteit_percentage_maatmaninkomen             | 50         |
      | is_medisch_duurzaam                                     | false      |
      | heeft_recht_op_uitkering_hoofdstuk_6_of_7               | false      |
      | ontvangt_wazo_uitkering_wegens_ziekte_door_zwangerschap | false      |
      | loondoorbetalings_of_ziekengeldtijdvak_loopt_nog        | false      |
      | periode_zonder_ziekengeld_29_lid_11_loopt_nog           | false      |
      | is_rechtens_vrijheid_ontnomen                           | false      |
      | onttrekt_zich_aan_vrijheidsstraf                        | false      |
      | woont_niet_in_nederland                                 | false      |
      | heeft_pensioengerechtigde_leeftijd_bereikt              | false      |
      | is_overleden                                            | false      |
      | is_uitreiziger                                          | false      |
      | in_staat_tot_werkzaamheden                              | true       |
      | aansprakelijkheidsverzekering_aanwezig                  | true       |
      | niet_eerder_proefplaatsing_zelfde_werkgever             | false      |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden          | true       |
    When I evaluate "mag_proefplaatsing_aangaan" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "mag_proefplaatsing_aangaan" is false
