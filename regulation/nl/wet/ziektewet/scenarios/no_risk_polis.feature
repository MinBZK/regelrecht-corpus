Feature: No-risk polis (Ziektewet artikel 29b)
  Als werkgever
  Wil ik weten of ik recht heb op de no-risk polis
  Zodat ik bij ziekte van de werknemer ziekengeld via UWV ontvang

  # Bron: Ziektewet artikel 29b (BWBR0001888) lid 1, 2 en 4.
  # Doelgroepafbakening loopt via cross-law sources naar Wet WIA
  # (BWBR0019057), Wajong (BWBR0008657) en Participatiewet (BWBR0015703).
  #
  # De doelgroep-inputs worden hier als parameters aangeleverd; dat overschrijft
  # de cross-law resolutie zodat elk lid van 29b los toetsbaar is.
  #
  # LET OP (review 2026-10-25, C8): dit bestand toetst het oude vlaggenmodel
  # van artikel 29b van vóór 1 juli 2026 (Ziektewet 2025-01-01): de
  # doelgroepen komen als losse ja/nee-vlaggen binnen. Het huidige model
  # (peildatum 2026-07-01) leidt de doelgroepen af uit de Wet WIA, de Wajong,
  # de Wfsv en de Participatiewet en vraagt daarvoor feiten die deze
  # scenario's niet hebben (datums, arbeidsongeschiktheid, registerfeiten).
  # Dat huidige model wordt getoetst in no_riskpolis_doelgroepen.feature,
  # grenswaarden_no_riskpolis.feature, no_riskpolis_wsw.feature en de
  # financieel_cv-bestanden. Dit bestand blijft staan als toets van het oude
  # model.

  Background:
    Given the calculation date is "2025-01-01"

  Scenario: Werknemer met WIA-uitkering geeft recht op no-risk polis (uitkomst heeft_recht_op_no_risk_polis)
    Given the following parameters:
      | bsn                               | 999990010 |
      | is_wsw_werknemer                  | false     |
      | is_wia_uitkeringsgerechtigd       | true      |
      | is_wia_min_35_arbeidsongeschikt   | false     |
      | heeft_voortgezet_wia_recht        | false     |
      | heeft_arbeidsbeperking_wia        | true      |
      | is_wajong_gerechtigd              | false     |
      | is_jonggehandicapt_schoolverlater | false     |
      | is_banenafspraak_doelgroep        | false     |
      | is_pwet_loonkostensubsidie        | false     |
      | is_beschut_werk                   | false     |
      | loonwaarde_lager_dan_minimumloon  | false     |
    When I evaluate "heeft_recht_op_no_risk_polis" of "ziektewet"
    Then the execution succeeds
    And output "heeft_recht_op_no_risk_polis" is true

  Scenario: Werknemer met WIA-uitkering geeft recht op no-risk polis (uitkomst duur_no_risk_polis_jaren)
    Given the following parameters:
      | bsn                               | 999990010 |
      | is_wsw_werknemer                  | false     |
      | is_wia_uitkeringsgerechtigd       | true      |
      | is_wia_min_35_arbeidsongeschikt   | false     |
      | heeft_voortgezet_wia_recht        | false     |
      | heeft_arbeidsbeperking_wia        | true      |
      | is_wajong_gerechtigd              | false     |
      | is_jonggehandicapt_schoolverlater | false     |
      | is_banenafspraak_doelgroep        | false     |
      | is_pwet_loonkostensubsidie        | false     |
      | is_beschut_werk                   | false     |
      | loonwaarde_lager_dan_minimumloon  | false     |
    When I evaluate "duur_no_risk_polis_jaren" of "ziektewet"
    Then the execution succeeds
    And output "duur_no_risk_polis_jaren" equals 5

  Scenario: Werknemer zonder doelgroepstatus heeft geen recht op no-risk polis (uitkomst heeft_recht_op_no_risk_polis)
    Given the following parameters:
      | bsn                               | 999990011 |
      | is_wsw_werknemer                  | false     |
      | is_wia_uitkeringsgerechtigd       | false     |
      | is_wia_min_35_arbeidsongeschikt   | false     |
      | heeft_voortgezet_wia_recht        | false     |
      | heeft_arbeidsbeperking_wia        | false     |
      | is_wajong_gerechtigd              | false     |
      | is_jonggehandicapt_schoolverlater | false     |
      | is_banenafspraak_doelgroep        | false     |
      | is_pwet_loonkostensubsidie        | false     |
      | is_beschut_werk                   | false     |
      | loonwaarde_lager_dan_minimumloon  | false     |
    When I evaluate "heeft_recht_op_no_risk_polis" of "ziektewet"
    Then the execution succeeds
    And output "heeft_recht_op_no_risk_polis" is false

  Scenario: Werknemer zonder doelgroepstatus heeft geen recht op no-risk polis (uitkomst duur_no_risk_polis_jaren)
    Given the following parameters:
      | bsn                               | 999990011 |
      | is_wsw_werknemer                  | false     |
      | is_wia_uitkeringsgerechtigd       | false     |
      | is_wia_min_35_arbeidsongeschikt   | false     |
      | heeft_voortgezet_wia_recht        | false     |
      | heeft_arbeidsbeperking_wia        | false     |
      | is_wajong_gerechtigd              | false     |
      | is_jonggehandicapt_schoolverlater | false     |
      | is_banenafspraak_doelgroep        | false     |
      | is_pwet_loonkostensubsidie        | false     |
      | is_beschut_werk                   | false     |
      | loonwaarde_lager_dan_minimumloon  | false     |
    When I evaluate "duur_no_risk_polis_jaren" of "ziektewet"
    Then the execution succeeds
    And output "duur_no_risk_polis_jaren" equals 0

  # Randgeval: lid 2 (banenafspraak) — duur is -1 (sentinel voor
  # 'onbeperkt', zie untranslatable in machine_readable van 29b.1).
  # Zo wint lid 2 ook bij overlap met lid 1 of lid 4 als langste termijn.
  Scenario: Doelgroep banenafspraak (lid 2 e) heeft recht op no-risk polis zonder vaste duur (uitkomst heeft_recht_op_no_risk_polis)
    Given the following parameters:
      | bsn                               | 999990012 |
      | is_wsw_werknemer                  | false     |
      | is_wia_uitkeringsgerechtigd       | false     |
      | is_wia_min_35_arbeidsongeschikt   | false     |
      | heeft_voortgezet_wia_recht        | false     |
      | heeft_arbeidsbeperking_wia        | false     |
      | is_wajong_gerechtigd              | false     |
      | is_jonggehandicapt_schoolverlater | false     |
      | is_banenafspraak_doelgroep        | true      |
      | is_pwet_loonkostensubsidie        | false     |
      | is_beschut_werk                   | false     |
      | loonwaarde_lager_dan_minimumloon  | true      |
    When I evaluate "heeft_recht_op_no_risk_polis" of "ziektewet"
    Then the execution succeeds
    And output "heeft_recht_op_no_risk_polis" is true

  # Randgeval: lid 2 (banenafspraak) — duur is -1 (sentinel voor
  # 'onbeperkt', zie untranslatable in machine_readable van 29b.1).
  # Zo wint lid 2 ook bij overlap met lid 1 of lid 4 als langste termijn.
  Scenario: Doelgroep banenafspraak (lid 2 e) heeft recht op no-risk polis zonder vaste duur (uitkomst duur_no_risk_polis_jaren)
    Given the following parameters:
      | bsn                               | 999990012 |
      | is_wsw_werknemer                  | false     |
      | is_wia_uitkeringsgerechtigd       | false     |
      | is_wia_min_35_arbeidsongeschikt   | false     |
      | heeft_voortgezet_wia_recht        | false     |
      | heeft_arbeidsbeperking_wia        | false     |
      | is_wajong_gerechtigd              | false     |
      | is_jonggehandicapt_schoolverlater | false     |
      | is_banenafspraak_doelgroep        | true      |
      | is_pwet_loonkostensubsidie        | false     |
      | is_beschut_werk                   | false     |
      | loonwaarde_lager_dan_minimumloon  | true      |
    When I evaluate "duur_no_risk_polis_jaren" of "ziektewet"
    Then the execution succeeds
    And output "duur_no_risk_polis_jaren" equals -1
