# BW 2:394: openbaarmaking van de jaarrekening en de termijnen.
# Herkomst per scenario: werkdocument 02-pakket-afbakening.md van het traject
# kvk-deponeringscheck. Boekjaar 2025 (kalenderjaar). De rekendatum is nog
# niet gekozen; de parameter peildatum staat per scenario.
Feature: BW 2:394 deponeren en termijnen

  # De modellen hebben untranslatables die nog niet zijn aanvaard
  # (accepted: false). In de standaardmodus weigert de engine dan het hele
  # artikel. Met "warn" rekent de engine door met het deel dat wel is vertaald.
  # Deze regel kan weg zodra over de untranslatables is beslist.
  Background:
    Given the untranslatable mode is "warn"
    Given the calculation date is "2026-07-01"
    Given the following parameters:
      | kvk_nummer                                       | 12345678   |
      | peildatum                                        | 2026-07-01 |
      | einde_boekjaar                                   | 2025-12-31 |
      | einde_termijn_opmaken                            | 2026-05-31 |
      | jaarrekening_is_vastgesteld                      | true       |
      | datum_vaststelling                               | 2026-06-15 |
      | jaarrekening_in_nederlandse_taal_vervaardigd     | true       |
      | taal_gedeponeerde_jaarrekening                   | NEDERLANDS |
      | jaarrekening_gerechtelijk_vernietigd             | false      |
      | stukken_ten_kantore_ter_inzage                   | false      |
      | afschrift_op_verzoek_ten_hoogste_tegen_kostprijs | false      |
      | ontheffing_verleend                              | false      |
      | boekjaar_volgnummer | 5 |
      | voldoet_op_balansdatum_eerste_boekjaar_aan_vereisten_artikel_395a | false |
      | is_beleggingsmaatschappij_of_icbe | false |
      | artikel_401_lid_1_geldt | false |
      | heeft_effecten_toegelaten_tot_handel_op_gereglementeerde_markt | false |
      | is_participatieonderneming | false |
      | is_kredietinstelling | false |
      | is_instelling_als_bedoeld_in_artikel_2_lid_5 | false |
      | is_verzekeringsonderneming | false |

  # Scenario 11 uit 02. MvT 34 176 nr. 3: "openbaarmaking van de jaarrekening
  # binnen acht dagen na vaststelling van de jaarrekening (artikel 2:394 lid 1
  # BW)".
  Scenario: Acht dagen na de vaststelling
    When I evaluate outputs "plicht_openbaarmaking_vastgestelde_jaarrekening, uiterste_datum_openbaarmaking_na_vaststelling, dag_van_vaststelling_moet_zijn_vermeld" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "plicht_openbaarmaking_vastgestelde_jaarrekening" is true
    Then output "uiterste_datum_openbaarmaking_na_vaststelling" equals "2026-06-23"
    Then output "dag_van_vaststelling_moet_zijn_vermeld" is true

  # Scenario 12 uit 02. MvT bij art. 394: de uiterste termijn "wordt verkort
  # tot twaalf maanden".
  Scenario: Uiterlijk twaalf maanden na afloop van het boekjaar
    When I evaluate outputs "uiterste_datum_openbaarmaking_na_boekjaar, plicht_openbaarmaking_uiterlijk_na_boekjaar" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "uiterste_datum_openbaarmaking_na_boekjaar" equals "2026-12-31"
    Then output "plicht_openbaarmaking_uiterlijk_na_boekjaar" is true

  # Scenario 13 uit 02. MvT bij art. 394: "indien de jaarrekening niet binnen
  # twee maanden na de termijn voor het opmaken van de jaarrekening is
  # vastgesteld".
  Scenario: Niet vastgesteld, twee maanden na de termijn voor het opmaken verstreken
    Given the following parameters:
      | jaarrekening_is_vastgesteld | false      |
      | peildatum                   | 2026-08-15 |
    When I evaluate outputs "uiterste_datum_vaststelling, plicht_openbaarmaking_opgemaakte_jaarrekening, vermelding_nog_niet_vastgesteld_vereist, plicht_openbaarmaking_vastgestelde_jaarrekening" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "uiterste_datum_vaststelling" equals "2026-07-31"
    Then output "plicht_openbaarmaking_opgemaakte_jaarrekening" is true
    Then output "vermelding_nog_niet_vastgesteld_vereist" is true
    Then output "plicht_openbaarmaking_vastgestelde_jaarrekening" is false

  # Scenario 13 uit 02, lid 2: binnen de twee maanden is er nog geen plicht om
  # de opgemaakte jaarrekening openbaar te maken.
  Scenario: Niet vastgesteld, de twee maanden lopen nog
    Given the following parameters:
      | jaarrekening_is_vastgesteld | false      |
      | peildatum                   | 2026-07-31 |
    When I evaluate "plicht_openbaarmaking_opgemaakte_jaarrekening" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "plicht_openbaarmaking_opgemaakte_jaarrekening" is false

  # Eigen scenario, lid 2: op tijd vastgesteld, dan geldt lid 1 en niet lid 2.
  Scenario: Op tijd vastgesteld
    Given parameter "peildatum" is "2026-08-15"
    When I evaluate "plicht_openbaarmaking_opgemaakte_jaarrekening" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "plicht_openbaarmaking_opgemaakte_jaarrekening" is false

  # Eigen scenario, lid 2: "niet binnen twee maanden". Vaststelling op de
  # laatste dag van de twee maanden (2026-07-31) is op tijd.
  Scenario: Vastgesteld op de laatste dag van de twee maanden
    Given the following parameters:
      | datum_vaststelling | 2026-07-31 |
      | peildatum          | 2026-08-15 |
    When I evaluate "plicht_openbaarmaking_opgemaakte_jaarrekening" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "plicht_openbaarmaking_opgemaakte_jaarrekening" is false

  # Eigen scenario, lid 2: vaststelling een dag na de twee maanden is te laat.
  Scenario: Vastgesteld een dag na de twee maanden
    Given the following parameters:
      | datum_vaststelling | 2026-08-01 |
      | peildatum          | 2026-08-15 |
    When I evaluate "plicht_openbaarmaking_opgemaakte_jaarrekening" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "plicht_openbaarmaking_opgemaakte_jaarrekening" is true

  # Eigen scenario's, lid 1: "de volledig in de Nederlandse taal gestelde
  # jaarrekening of, als die niet is vervaardigd, de jaarrekening in het
  # Frans, Duits of Engels".
  Scenario Outline: Taal van de gedeponeerde jaarrekening: <geval>
    Given the following parameters:
      | jaarrekening_in_nederlandse_taal_vervaardigd | <nederlandse_vervaardigd> |
      | taal_gedeponeerde_jaarrekening               | <taal>                    |
    When I evaluate "taal_jaarrekening_voldoet" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "taal_jaarrekening_voldoet" is <voldoet>

    Examples:
      | geval                                       | nederlandse_vervaardigd | taal       | voldoet |
      | Nederlands                                  | true                    | NEDERLANDS | true    |
      | Engels terwijl een Nederlandse is gemaakt   | true                    | ENGELS     | false   |
      | Engels, geen Nederlandse gemaakt            | false                   | ENGELS     | true    |
      | Spaans, geen Nederlandse gemaakt            | false                   | SPAANS     | false   |

  # Scenario 11 uit 02, lid 1: "indien van toepassing op de wijze als
  # voorgeschreven bij of krachtens artikel 19a van de Handelsregisterwet
  # 2007". Het model leest de uitkomst wijze_van_deponering uit de
  # Handelsregisterwet 2007; die wet heeft op de branch geen model.
  @wip
  Scenario: Wijze van deponeren volgens artikel 19a Handelsregisterwet 2007
    Given law "handelsregisterwet_2007" is loaded
    When I evaluate "wijze_van_deponering" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
