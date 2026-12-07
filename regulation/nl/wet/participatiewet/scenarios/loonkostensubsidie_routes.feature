Feature: Alle routes van de loonkostensubsidie, Participatiewet artikel 10d
  Als gemeente
  Wil ik elke weg naar en elke rekenwijze van de loonkostensubsidie doorgerekend zien
  Zodat geen route alleen op papier bestaat

  # Toegevoegd 2026-10-11. De persona-scenario's lopen alleen over lid 2
  # onderdeel b met lid 4. Dit bestand dekt de overige routes van het
  # artikel, zodat elke uitkomst op de uitkomstenkaart een trace heeft:
  #   - lid 1 onderdeel a: het college heeft eerst de loonwaarde vastgesteld;
  #   - lid 1 onderdeel b met lid 5: vaststelling achterwege, 50 procent
  #     gedurende ten hoogste zes maanden, daarna lid 4;
  #   - lid 2 onderdeel a (onderwijs beëindigd) en c (zonder startkwalificatie);
  #   - lid 3: de Wsw-uitsluiting;
  #   - lid 4: het maximum van 70 procent dat bindt bij een lage loonwaarde.
  #
  # Bedragen per 1 juli 2026: minimumloon met vakantiebijslag 252396 eurocent;
  # maximum 70 procent daarvan = 176677,2; forfait 50 procent = 126198.
  # De vergoeding voor werkgeverslasten (Regeling loonkostensubsidie
  # Participatiewet 2021, artikel 1: 25 procent) komt daar bovenop en valt
  # buiten het maximum (jurist, 10 november 2026). Tot die datum zat de
  # vergoeding in de grondslag van het maximum en van het forfait (315495),
  # met een maximum van 220846,5 en een forfait van 157747,5 zonder aparte
  # vergoeding. Het model rekent de vergoeding over het bedrag van de
  # loonkostensubsidie; of dat de bedoelde loonkosten zijn, is een open
  # lezing (markering bij artikel 10d).

  # Afgeleid op 2026-10-25 (review B1): datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b
  # vervangt de boolean was_persoon_7_lid_1_a_of_7a_in_zes_maanden_voorafgaand
  # (Pwet 10d lid 2 onderdeel b). Waar die onwaar was, staat de datum op null:
  # de persoon was nooit zo'n persoon. Onderdeel b blijft dan onwaar en de
  # uitkomst gelijk.

  Background:
    Given the calculation date is "2026-07-01"

  Scenario: Lid 1 onderdeel a, loonwaarde vooraf vastgesteld, voltijd (uitkomst heeft_recht_op_lks_lid_1)
    Given the following parameters:
      | bsn                                                       | 999990301  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "heeft_recht_op_lks_lid_1" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks_lid_1" is true

  Scenario: Lid 1 onderdeel a, loonwaarde vooraf vastgesteld, voltijd (uitkomst heeft_recht_op_lks_lid_2)
    Given the following parameters:
      | bsn                                                       | 999990301  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "heeft_recht_op_lks_lid_2" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks_lid_2" is false

  Scenario: Lid 1 onderdeel a, loonwaarde vooraf vastgesteld, voltijd (uitkomst heeft_recht_op_lks)
    Given the following parameters:
      | bsn                                                       | 999990301  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks" is true

  Scenario: Lid 1 onderdeel a, loonwaarde vooraf vastgesteld, voltijd (uitkomst volgt_de_vijftig_procent_route)
    Given the following parameters:
      | bsn                                                       | 999990301  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "volgt_de_vijftig_procent_route" of "participatiewet"
    Then the execution succeeds
    And output "volgt_de_vijftig_procent_route" is false

  Scenario: Lid 1 onderdeel a, loonwaarde vooraf vastgesteld, voltijd (uitkomst hoogte_lks_voltijd_eurocent_per_maand)
    Given the following parameters:
      | bsn                                                       | 999990301  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "hoogte_lks_voltijd_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_voltijd_eurocent_per_maand" equals 100958.4

  Scenario: Lid 1 onderdeel a, loonwaarde vooraf vastgesteld, voltijd (uitkomst hoogte_lks_eurocent_per_maand)
    Given the following parameters:
      | bsn                                                       | 999990301  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "hoogte_lks_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_eurocent_per_maand" equals 100958.4

  Scenario: Lid 1 onderdeel a, loonwaarde vooraf vastgesteld, voltijd (uitkomst vergoeding_werkgeverslasten_eurocent_per_maand)
    Given the following parameters:
      | bsn                                                       | 999990301  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "vergoeding_werkgeverslasten_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "vergoeding_werkgeverslasten_eurocent_per_maand" equals 25239.6

  Scenario: Lid 1 onderdeel a, loonwaarde vooraf vastgesteld, voltijd (uitkomst hoogte_lks_met_vergoeding_werkgeverslasten_eurocent_per_maand)
    Given the following parameters:
      | bsn                                                       | 999990301  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "hoogte_lks_met_vergoeding_werkgeverslasten_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_met_vergoeding_werkgeverslasten_eurocent_per_maand" equals 126198

  Scenario: Lid 1 onderdeel b met lid 5, vaststelling achterwege, binnen zes maanden na aanvang (uitkomst heeft_recht_op_lks_lid_1)
    # Aanvang 1 maart, peildatum 1 juli: binnen de zes maanden. Het college
    # heeft nog geen loonwaarde; het percentage staat op nul.
    # Lid 5: 50 procent van 252396 = 126198; de vergoeding voor
    # werkgeverslasten komt erbovenop: 25 procent van 126198 = 31549,5
    # (jurist, 10 november 2026: "bij fft lks 50%wml").
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 0          |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2026-03-01 |
    When I evaluate "heeft_recht_op_lks_lid_1" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks_lid_1" is true

  Scenario: Lid 1 onderdeel b met lid 5, vaststelling achterwege, binnen zes maanden na aanvang (uitkomst heeft_recht_op_lks)
    # Aanvang 1 maart, peildatum 1 juli: binnen de zes maanden. Het college
    # heeft nog geen loonwaarde; het percentage staat op nul.
    # Lid 5: 50 procent van 252396 = 126198; de vergoeding voor
    # werkgeverslasten komt erbovenop: 25 procent van 126198 = 31549,5
    # (jurist, 10 november 2026: "bij fft lks 50%wml").
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 0          |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2026-03-01 |
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks" is true

  Scenario: Lid 1 onderdeel b met lid 5, vaststelling achterwege, binnen zes maanden na aanvang (uitkomst volgt_de_vijftig_procent_route)
    # Aanvang 1 maart, peildatum 1 juli: binnen de zes maanden. Het college
    # heeft nog geen loonwaarde; het percentage staat op nul.
    # Lid 5: 50 procent van 252396 = 126198; de vergoeding voor
    # werkgeverslasten komt erbovenop: 25 procent van 126198 = 31549,5
    # (jurist, 10 november 2026: "bij fft lks 50%wml").
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 0          |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2026-03-01 |
    When I evaluate "volgt_de_vijftig_procent_route" of "participatiewet"
    Then the execution succeeds
    And output "volgt_de_vijftig_procent_route" is true

  Scenario: Lid 1 onderdeel b met lid 5, vaststelling achterwege, binnen zes maanden na aanvang (uitkomst hoogte_lks_lid_5_voltijd_eurocent_per_maand)
    # Aanvang 1 maart, peildatum 1 juli: binnen de zes maanden. Het college
    # heeft nog geen loonwaarde; het percentage staat op nul.
    # Lid 5: 50 procent van 252396 = 126198; de vergoeding voor
    # werkgeverslasten komt erbovenop: 25 procent van 126198 = 31549,5
    # (jurist, 10 november 2026: "bij fft lks 50%wml").
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 0          |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2026-03-01 |
    When I evaluate "hoogte_lks_lid_5_voltijd_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_lid_5_voltijd_eurocent_per_maand" equals 126198

  Scenario: Lid 1 onderdeel b met lid 5, vaststelling achterwege, binnen zes maanden na aanvang (uitkomst hoogte_lks_voltijd_eurocent_per_maand)
    # Aanvang 1 maart, peildatum 1 juli: binnen de zes maanden. Het college
    # heeft nog geen loonwaarde; het percentage staat op nul.
    # Lid 5: 50 procent van 252396 = 126198; de vergoeding voor
    # werkgeverslasten komt erbovenop: 25 procent van 126198 = 31549,5
    # (jurist, 10 november 2026: "bij fft lks 50%wml").
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 0          |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2026-03-01 |
    When I evaluate "hoogte_lks_voltijd_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_voltijd_eurocent_per_maand" equals 126198

  Scenario: Lid 1 onderdeel b met lid 5, vaststelling achterwege, binnen zes maanden na aanvang (uitkomst hoogte_lks_eurocent_per_maand)
    # Aanvang 1 maart, peildatum 1 juli: binnen de zes maanden. Het college
    # heeft nog geen loonwaarde; het percentage staat op nul.
    # Lid 5: 50 procent van 252396 = 126198; de vergoeding voor
    # werkgeverslasten komt erbovenop: 25 procent van 126198 = 31549,5
    # (jurist, 10 november 2026: "bij fft lks 50%wml").
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 0          |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2026-03-01 |
    When I evaluate "hoogte_lks_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_eurocent_per_maand" equals 126198

  Scenario: Lid 1 onderdeel b met lid 5, vaststelling achterwege, binnen zes maanden na aanvang (uitkomst vergoeding_werkgeverslasten_eurocent_per_maand)
    # Aanvang 1 maart, peildatum 1 juli: binnen de zes maanden. Het college
    # heeft nog geen loonwaarde; het percentage staat op nul.
    # Lid 5: 50 procent van 252396 = 126198; de vergoeding voor
    # werkgeverslasten komt erbovenop: 25 procent van 126198 = 31549,5
    # (jurist, 10 november 2026: "bij fft lks 50%wml").
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 0          |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2026-03-01 |
    When I evaluate "vergoeding_werkgeverslasten_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "vergoeding_werkgeverslasten_eurocent_per_maand" equals 31549.5

  Scenario: Lid 1 onderdeel b met lid 5, vaststelling achterwege, binnen zes maanden na aanvang (uitkomst hoogte_lks_met_vergoeding_werkgeverslasten_eurocent_per_maand)
    # Aanvang 1 maart, peildatum 1 juli: binnen de zes maanden. Het college
    # heeft nog geen loonwaarde; het percentage staat op nul.
    # Lid 5: 50 procent van 252396 = 126198; de vergoeding voor
    # werkgeverslasten komt erbovenop: 25 procent van 126198 = 31549,5
    # (jurist, 10 november 2026: "bij fft lks 50%wml").
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 0          |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2026-03-01 |
    When I evaluate "hoogte_lks_met_vergoeding_werkgeverslasten_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_met_vergoeding_werkgeverslasten_eurocent_per_maand" equals 157747.5

  Scenario: Lid 1 onderdeel b na zes maanden, het college heeft de loonwaarde alsnog vastgesteld, lid 4 geldt (uitkomst heeft_recht_op_lks)
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2025-12-01 |
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks" is true

  Scenario: Lid 1 onderdeel b na zes maanden, het college heeft de loonwaarde alsnog vastgesteld, lid 4 geldt (uitkomst volgt_de_vijftig_procent_route)
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2025-12-01 |
    When I evaluate "volgt_de_vijftig_procent_route" of "participatiewet"
    Then the execution succeeds
    And output "volgt_de_vijftig_procent_route" is false

  Scenario: Lid 1 onderdeel b na zes maanden, het college heeft de loonwaarde alsnog vastgesteld, lid 4 geldt (uitkomst hoogte_lks_lid_5_voltijd_eurocent_per_maand)
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2025-12-01 |
    When I evaluate "hoogte_lks_lid_5_voltijd_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_lid_5_voltijd_eurocent_per_maand" equals 0

  Scenario: Lid 1 onderdeel b na zes maanden, het college heeft de loonwaarde alsnog vastgesteld, lid 4 geldt (uitkomst hoogte_lks_voltijd_eurocent_per_maand)
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2025-12-01 |
    When I evaluate "hoogte_lks_voltijd_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_voltijd_eurocent_per_maand" equals 100958.4

  Scenario: Lid 1 onderdeel b na zes maanden, het college heeft de loonwaarde nog niet vastgesteld, geen bedrag (uitkomst heeft_recht_op_lks)
    # Art. 10d lid 5, tweede zin: "Over het tijdvak na die periode stelt het
    # college de loonwaarde vast en verleent het college loonkostensubsidie met
    # inachtneming van het vierde lid." Zonder vastgestelde loonwaarde geen
    # lid-4-bedrag (loonwaarde 0 zou anders het maximum geven).
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 0          |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2025-12-01 |
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks" is true

  Scenario: Lid 1 onderdeel b na zes maanden, het college heeft de loonwaarde nog niet vastgesteld, geen bedrag (uitkomst volgt_de_vijftig_procent_route)
    # Art. 10d lid 5, tweede zin: "Over het tijdvak na die periode stelt het
    # college de loonwaarde vast en verleent het college loonkostensubsidie met
    # inachtneming van het vierde lid." Zonder vastgestelde loonwaarde geen
    # lid-4-bedrag (loonwaarde 0 zou anders het maximum geven).
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 0          |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2025-12-01 |
    When I evaluate "volgt_de_vijftig_procent_route" of "participatiewet"
    Then the execution succeeds
    And output "volgt_de_vijftig_procent_route" is false

  Scenario: Lid 1 onderdeel b na zes maanden, het college heeft de loonwaarde nog niet vastgesteld, geen bedrag (uitkomst hoogte_lks_lid_4_voltijd_eurocent_per_maand)
    # Art. 10d lid 5, tweede zin: "Over het tijdvak na die periode stelt het
    # college de loonwaarde vast en verleent het college loonkostensubsidie met
    # inachtneming van het vierde lid." Zonder vastgestelde loonwaarde geen
    # lid-4-bedrag (loonwaarde 0 zou anders het maximum geven).
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 0          |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2025-12-01 |
    When I evaluate "hoogte_lks_lid_4_voltijd_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_lid_4_voltijd_eurocent_per_maand" equals 0

  Scenario: Lid 1 onderdeel b na zes maanden, het college heeft de loonwaarde nog niet vastgesteld, geen bedrag (uitkomst hoogte_lks_voltijd_eurocent_per_maand)
    # Art. 10d lid 5, tweede zin: "Over het tijdvak na die periode stelt het
    # college de loonwaarde vast en verleent het college loonkostensubsidie met
    # inachtneming van het vierde lid." Zonder vastgestelde loonwaarde geen
    # lid-4-bedrag (loonwaarde 0 zou anders het maximum geven).
    Given the following parameters:
      | bsn                                                       | 999990302  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 0          |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | true       |
      | datum_aanvang_dienstbetrekking                            | 2025-12-01 |
    When I evaluate "hoogte_lks_voltijd_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_voltijd_eurocent_per_maand" equals 0

  Scenario: Lid 2 onderdeel a, deelname aan onderwijs beëindigd in de zes maanden vóór de aanvang (uitkomst voorafgaand_relevante_onderwijsroute_of_doelgroep)
    Given the following parameters:
      | bsn                                                       | 999990303  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a                    | 2025-10-01 |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | false      |
      | dienstbetrekking_is_tot_stand_gekomen                     | false      |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-01-01 |
    When I evaluate "voorafgaand_relevante_onderwijsroute_of_doelgroep" of "participatiewet"
    Then the execution succeeds
    And output "voorafgaand_relevante_onderwijsroute_of_doelgroep" is true

  Scenario: Lid 2 onderdeel a, deelname aan onderwijs beëindigd in de zes maanden vóór de aanvang (uitkomst aanvraag_lks_binnen_zes_maanden)
    Given the following parameters:
      | bsn                                                       | 999990303  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a                    | 2025-10-01 |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | false      |
      | dienstbetrekking_is_tot_stand_gekomen                     | false      |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-01-01 |
    When I evaluate "aanvraag_lks_binnen_zes_maanden" of "participatiewet"
    Then the execution succeeds
    And output "aanvraag_lks_binnen_zes_maanden" is true

  Scenario: Lid 2 onderdeel a, deelname aan onderwijs beëindigd in de zes maanden vóór de aanvang (uitkomst heeft_recht_op_lks_lid_2)
    Given the following parameters:
      | bsn                                                       | 999990303  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a                    | 2025-10-01 |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | false      |
      | dienstbetrekking_is_tot_stand_gekomen                     | false      |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-01-01 |
    When I evaluate "heeft_recht_op_lks_lid_2" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks_lid_2" is true

  Scenario: Lid 2 onderdeel a, deelname aan onderwijs beëindigd in de zes maanden vóór de aanvang (uitkomst heeft_recht_op_lks)
    Given the following parameters:
      | bsn                                                       | 999990303  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a                    | 2025-10-01 |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | false      |
      | dienstbetrekking_is_tot_stand_gekomen                     | false      |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-01-01 |
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks" is true

  Scenario: Lid 2 onderdeel c, onderwijs zonder startkwalificatie (uitkomst voorafgaand_relevante_onderwijsroute_of_doelgroep)
    Given the following parameters:
      | bsn                                                       | 999990304  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | true       |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | false      |
      | dienstbetrekking_is_tot_stand_gekomen                     | false      |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-01-01 |
    When I evaluate "voorafgaand_relevante_onderwijsroute_of_doelgroep" of "participatiewet"
    Then the execution succeeds
    And output "voorafgaand_relevante_onderwijsroute_of_doelgroep" is true

  Scenario: Lid 2 onderdeel c, onderwijs zonder startkwalificatie (uitkomst heeft_recht_op_lks_lid_2)
    Given the following parameters:
      | bsn                                                       | 999990304  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | true       |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | false      |
      | dienstbetrekking_is_tot_stand_gekomen                     | false      |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-01-01 |
    When I evaluate "heeft_recht_op_lks_lid_2" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks_lid_2" is true

  Scenario: Lid 2 onderdeel c, onderwijs zonder startkwalificatie (uitkomst heeft_recht_op_lks)
    Given the following parameters:
      | bsn                                                       | 999990304  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | true       |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | false      |
      | dienstbetrekking_is_tot_stand_gekomen                     | false      |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-01-01 |
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks" is true

  Scenario: Lid 2 zonder voorafgaande route en zonder lid 1 geeft geen recht (uitkomst voorafgaand_relevante_onderwijsroute_of_doelgroep)
    Given the following parameters:
      | bsn                                                       | 999990305  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a                    | 2025-03-01 |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | false      |
      | dienstbetrekking_is_tot_stand_gekomen                     | false      |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-01-01 |
    When I evaluate "voorafgaand_relevante_onderwijsroute_of_doelgroep" of "participatiewet"
    Then the execution succeeds
    And output "voorafgaand_relevante_onderwijsroute_of_doelgroep" is false

  Scenario: Lid 2 zonder voorafgaande route en zonder lid 1 geeft geen recht (uitkomst heeft_recht_op_lks)
    Given the following parameters:
      | bsn                                                       | 999990305  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a                    | 2025-03-01 |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | false      |
      | dienstbetrekking_is_tot_stand_gekomen                     | false      |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-01-01 |
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks" is false

  Scenario: Lid 2 zonder voorafgaande route en zonder lid 1 geeft geen recht (uitkomst hoogte_lks_eurocent_per_maand)
    Given the following parameters:
      | bsn                                                       | 999990305  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a                    | 2025-03-01 |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | false      |
      | dienstbetrekking_is_tot_stand_gekomen                     | false      |
      | college_heeft_loonwaarde_vastgesteld                      | false      |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-01-01 |
    When I evaluate "hoogte_lks_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_eurocent_per_maand" equals 0

  Scenario: Lid 3, een Wsw-dienstbetrekking is uitgesloten (uitkomst is_uitgesloten_lid_3)
    Given the following parameters:
      | bsn                                                       | 999990306  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | true       |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "is_uitgesloten_lid_3" of "participatiewet"
    Then the execution succeeds
    And output "is_uitgesloten_lid_3" is true

  Scenario: Lid 3, een Wsw-dienstbetrekking is uitgesloten (uitkomst heeft_recht_op_lks_lid_1)
    Given the following parameters:
      | bsn                                                       | 999990306  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | true       |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "heeft_recht_op_lks_lid_1" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks_lid_1" is true

  Scenario: Lid 3, een Wsw-dienstbetrekking is uitgesloten (uitkomst heeft_recht_op_lks)
    Given the following parameters:
      | bsn                                                       | 999990306  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | true       |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks" is false

  Scenario: Lid 3, een Wsw-dienstbetrekking is uitgesloten (uitkomst hoogte_lks_eurocent_per_maand)
    Given the following parameters:
      | bsn                                                       | 999990306  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | true       |
      | loonwaarde_percentage                                     | 60         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "hoogte_lks_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_eurocent_per_maand" equals 0

  Scenario: Lid 4, het maximum van 70 procent bindt bij een loonwaarde van 10 procent, de vergoeding voor werkgeverslasten komt erbovenop (uitkomst bruto_subsidie_eurocent_per_maand)
    # Verschil 252396 − 25239,6 = 227156,4; maximum 70 procent van 252396 =
    # 176677,2 is lager. De vergoeding voor werkgeverslasten valt buiten het
    # maximum: 25 procent van 176677,2 = 44169,3, samen 220846,5 (jurist,
    # 10 november 2026).
    Given the following parameters:
      | bsn                                                       | 999990307  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 10         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "bruto_subsidie_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "bruto_subsidie_eurocent_per_maand" equals 227156.4

  Scenario: Lid 4, het maximum van 70 procent bindt bij een loonwaarde van 10 procent, de vergoeding voor werkgeverslasten komt erbovenop (uitkomst maximum_subsidie_eurocent_per_maand)
    # Verschil 252396 − 25239,6 = 227156,4; maximum 70 procent van 252396 =
    # 176677,2 is lager. De vergoeding voor werkgeverslasten valt buiten het
    # maximum: 25 procent van 176677,2 = 44169,3, samen 220846,5 (jurist,
    # 10 november 2026).
    Given the following parameters:
      | bsn                                                       | 999990307  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 10         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "maximum_subsidie_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "maximum_subsidie_eurocent_per_maand" equals 176677.2

  Scenario: Lid 4, het maximum van 70 procent bindt bij een loonwaarde van 10 procent, de vergoeding voor werkgeverslasten komt erbovenop (uitkomst hoogte_lks_voltijd_eurocent_per_maand)
    # Verschil 252396 − 25239,6 = 227156,4; maximum 70 procent van 252396 =
    # 176677,2 is lager. De vergoeding voor werkgeverslasten valt buiten het
    # maximum: 25 procent van 176677,2 = 44169,3, samen 220846,5 (jurist,
    # 10 november 2026).
    Given the following parameters:
      | bsn                                                       | 999990307  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 10         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "hoogte_lks_voltijd_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_voltijd_eurocent_per_maand" equals 176677.2

  Scenario: Lid 4, het maximum van 70 procent bindt bij een loonwaarde van 10 procent, de vergoeding voor werkgeverslasten komt erbovenop (uitkomst hoogte_lks_eurocent_per_maand)
    # Verschil 252396 − 25239,6 = 227156,4; maximum 70 procent van 252396 =
    # 176677,2 is lager. De vergoeding voor werkgeverslasten valt buiten het
    # maximum: 25 procent van 176677,2 = 44169,3, samen 220846,5 (jurist,
    # 10 november 2026).
    Given the following parameters:
      | bsn                                                       | 999990307  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 10         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "hoogte_lks_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_eurocent_per_maand" equals 176677.2

  Scenario: Lid 4, het maximum van 70 procent bindt bij een loonwaarde van 10 procent, de vergoeding voor werkgeverslasten komt erbovenop (uitkomst vergoeding_werkgeverslasten_eurocent_per_maand)
    # Verschil 252396 − 25239,6 = 227156,4; maximum 70 procent van 252396 =
    # 176677,2 is lager. De vergoeding voor werkgeverslasten valt buiten het
    # maximum: 25 procent van 176677,2 = 44169,3, samen 220846,5 (jurist,
    # 10 november 2026).
    Given the following parameters:
      | bsn                                                       | 999990307  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 10         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "vergoeding_werkgeverslasten_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "vergoeding_werkgeverslasten_eurocent_per_maand" equals 44169.3

  Scenario: Lid 4, het maximum van 70 procent bindt bij een loonwaarde van 10 procent, de vergoeding voor werkgeverslasten komt erbovenop (uitkomst hoogte_lks_met_vergoeding_werkgeverslasten_eurocent_per_maand)
    # Verschil 252396 − 25239,6 = 227156,4; maximum 70 procent van 252396 =
    # 176677,2 is lager. De vergoeding voor werkgeverslasten valt buiten het
    # maximum: 25 procent van 176677,2 = 44169,3, samen 220846,5 (jurist,
    # 10 november 2026).
    Given the following parameters:
      | bsn                                                       | 999990307  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 10         |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "hoogte_lks_met_vergoeding_werkgeverslasten_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_met_vergoeding_werkgeverslasten_eurocent_per_maand" equals 220846.5

  Scenario: Lid 4, een loonwaarde van 100 procent laat geen verschil over (uitkomst heeft_recht_op_lks)
    Given the following parameters:
      | bsn                                                       | 999990308  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 100        |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks" is true

  Scenario: Lid 4, een loonwaarde van 100 procent laat geen verschil over (uitkomst hoogte_lks_voltijd_eurocent_per_maand)
    Given the following parameters:
      | bsn                                                       | 999990308  |
      | behoort_tot_doelgroep_lks                                 | true       |
      | kan_minimumloon_niet_verdienen                            | true       |
      | datum_aanvraag_lks                                        | null       |
      | datum_einde_deelname_onderwijs_lid_2_a                    | null       |
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b              | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false      |
      | is_wsw_dienstbetrekking                                   | false      |
      | loonwaarde_percentage                                     | 100        |
      | overeengekomen_arbeidsduur_uren_per_week                  | 36         |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan      | true       |
      | dienstbetrekking_is_tot_stand_gekomen                     | true       |
      | college_heeft_loonwaarde_vastgesteld                      | true       |
      | vaststelling_loonwaarde_blijft_achterwege                 | false      |
      | datum_aanvang_dienstbetrekking                            | 2026-06-01 |
    When I evaluate "hoogte_lks_voltijd_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_voltijd_eurocent_per_maand" equals 0
