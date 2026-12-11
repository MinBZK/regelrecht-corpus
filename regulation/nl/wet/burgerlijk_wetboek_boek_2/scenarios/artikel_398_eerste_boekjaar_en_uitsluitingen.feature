# BW 2:398: eerste en tweede boekjaar, besluit van de algemene vergadering,
# uitgesloten rechtspersonen.
# Herkomst per scenario: werkdocument 02-pakket-afbakening.md van het traject
# kvk-deponeringscheck. De rekendatum is nog niet gekozen; 2026-07-01 is de
# ingangsdatum van de gebruikte versie.
Feature: BW 2:398 eerste boekjaar, algemene vergadering en uitsluitingen

  # De modellen hebben untranslatables die nog niet zijn aanvaard
  # (accepted: false). In de standaardmodus weigert de engine dan het hele
  # artikel. Met "warn" rekent de engine door met het deel dat wel is vertaald.
  # Deze regel kan weg zodra over de untranslatables is beslist.
  Background:
    Given the untranslatable mode is "warn"
    Given the calculation date is "2026-07-01"
    Given the following parameters:
      | rsin                                                             | 001234567  |
      | boekjaar_volgnummer                                              | 1          |
      | balansdatum_eerste_boekjaar                                      | 2026-12-31 |
      | begin_boekjaar                                                   | 2026-01-01 |
      | is_beleggingsmaatschappij_of_icbe                                | false      |
      | is_stichting_of_vereniging_als_bedoeld_in_artikel_360_lid_3      | false      |
      | heeft_effecten_toegelaten_tot_handel_op_gereglementeerde_markt   | false      |
      | voldoet_op_balansdatum_eerste_boekjaar_aan_vereisten_artikel_395a | true      |
      | voldoet_op_balansdatum_eerste_boekjaar_aan_vereisten_artikel_396 | true       |
      | voldoet_op_balansdatum_eerste_boekjaar_aan_vereisten_artikel_397 | true       |
      | artikel_401_lid_1_geldt                                          | false      |

  # Scenario 2 uit 02. MvT 34 176 nr. 3 bij art. 398: "Voor nieuwe
  # rechtspersonen wordt voor het bepalen van het toepasselijke
  # jaarrekeningregime alleen gekeken naar de toestand op de balansdatum van
  # het eerste boekjaar." Lid 1: "voor het eerste en tweede boekjaar". Het
  # derde boekjaar en "niet voldaan" zijn eigen scenario's uit de wettekst.
  Scenario Outline: Artikel <artikel> op grond van het eerste boekjaar: <geval>
    Given the following parameters:
      | boekjaar_volgnummer                                                   | <boekjaar> |
      | voldoet_op_balansdatum_eerste_boekjaar_aan_vereisten_artikel_<artikel> | <voldoet>  |
    When I evaluate "artikel_<artikel>_geldt_op_grond_van_eerste_boekjaar" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "artikel_<artikel>_geldt_op_grond_van_eerste_boekjaar" is <geldt>

    Examples:
      | artikel | geval                          | boekjaar | voldoet | geldt |
      | 395a    | eerste boekjaar, voldaan       | 1        | true    | true  |
      | 395a    | tweede boekjaar, voldaan       | 2        | true    | true  |
      | 395a    | derde boekjaar                 | 3        | true    | false |
      | 395a    | eerste boekjaar, niet voldaan  | 1        | false   | false |
      | 396     | eerste boekjaar, voldaan       | 1        | true    | true  |
      | 396     | tweede boekjaar, voldaan       | 2        | true    | true  |
      | 396     | derde boekjaar                 | 3        | true    | false |
      | 396     | eerste boekjaar, niet voldaan  | 1        | false   | false |
      | 397     | eerste boekjaar, voldaan       | 1        | true    | true  |
      | 397     | tweede boekjaar, voldaan       | 2        | true    | true  |
      | 397     | derde boekjaar                 | 3        | true    | false |
      | 397     | eerste boekjaar, niet voldaan  | 1        | false   | false |

  # Scenario 7 uit 02, lid 2: "uiterlijk zes maanden na het begin van het
  # boekjaar". Rechtsvraag (04-analyse-toets-aan-de-wettekst, vraag 3): het model geeft
  # 1 juli bij een boekjaar dat op 1 januari begint. De verwachte uitkomst
  # is de lezing van het model en is niet vastgesteld.
  @wip
  Scenario: Uiterste datum voor het besluit van de algemene vergadering
    When I evaluate "uiterste_datum_besluit_algemene_vergadering" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "uiterste_datum_besluit_algemene_vergadering" equals "2026-07-01"

  # Scenario 7 uit 02. MvT bij art. 398: de vrijstellingen gelden "voor zover de
  # algemene vergadering uiterlijk zes maanden na het begin van het boekjaar
  # niet anders heeft besloten". Het boekjaar begint op 2026-01-01. Een
  # besluit op 30 juni is op tijd, een besluit op 2 juli te laat.
  Scenario Outline: Besluit van de algemene vergadering over artikel <artikel>: <geval>
    Given the following parameters:
      | algemene_vergadering_heeft_anders_besloten_artikel_<artikel> | <besloten> |
      | datum_besluit_algemene_vergadering                           | <datum>    |
    When I evaluate "vrijstellingen_artikel_<artikel>_niet_door_algemene_vergadering_uitgesloten" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "vrijstellingen_artikel_<artikel>_niet_door_algemene_vergadering_uitgesloten" is <gelden>

    Examples:
      | artikel | geval                       | besloten | datum      | gelden |
      | 395a    | op tijd anders besloten     | true     | 2026-05-15 | false  |
      | 395a    | op 30 juni                  | true     | 2026-06-30 | false  |
      | 395a    | een dag te laat             | true     | 2026-07-02 | true   |
      | 395a    | niet anders besloten        | false    | 2026-05-15 | true   |
      | 396     | op tijd anders besloten     | true     | 2026-05-15 | false  |
      | 396     | op 30 juni                  | true     | 2026-06-30 | false  |
      | 396     | een dag te laat             | true     | 2026-07-02 | true   |
      | 396     | niet anders besloten        | false    | 2026-05-15 | true   |
      | 397     | op tijd anders besloten     | true     | 2026-05-15 | false  |
      | 397     | op 30 juni                  | true     | 2026-06-30 | false  |
      | 397     | een dag te laat             | true     | 2026-07-02 | true   |
      | 397     | niet anders besloten        | false    | 2026-05-15 | true   |

  # Rechtsvraag (04-analyse-toets-aan-de-wettekst, vraag 3). Het boekjaar begint op
  # 1 januari. Het model rekent 1 juli als laatste dag van de zes maanden.
  # Loopt de termijn af op 30 juni, dan is een besluit op 1 juli te laat. De
  # verwachte uitkomst hieronder is de lezing van het model en is niet
  # vastgesteld.
  @wip
  Scenario: Besluit van de algemene vergadering op 1 juli
    Given the following parameters:
      | algemene_vergadering_heeft_anders_besloten_artikel_395a | true       |
      | datum_besluit_algemene_vergadering                      | 2026-07-01 |
    When I evaluate "vrijstellingen_artikel_395a_niet_door_algemene_vergadering_uitgesloten" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "vrijstellingen_artikel_395a_niet_door_algemene_vergadering_uitgesloten" is false

  # Scenario 7 uit 02, lid 2: zonder besluit gelden de vrijstellingen.
  Scenario: De algemene vergadering heeft geen besluit genomen
    Given parameter "algemene_vergadering_heeft_anders_besloten_artikel_395a" is "false"
    When I evaluate "vrijstellingen_artikel_395a_niet_door_algemene_vergadering_uitgesloten" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "vrijstellingen_artikel_395a_niet_door_algemene_vergadering_uitgesloten" is true

  # Eigen scenario, bij 03-pakket-gegevens: is niet opgegeven of de algemene
  # vergadering anders heeft besloten, dan is de uitkomst onbekend. Niet
  # opgegeven is voor de engine iets anders dan "geen besluit".
  Scenario: Niet opgegeven of de algemene vergadering anders heeft besloten
    When I evaluate "vrijstellingen_artikel_395a_niet_door_algemene_vergadering_uitgesloten" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "vrijstellingen_artikel_395a_niet_door_algemene_vergadering_uitgesloten" is unknown for lack of "algemene_vergadering_heeft_anders_besloten_artikel_395a"

  # Scenario 8 uit 02, lid 3: beleggingsmaatschappij waarvoor art. 401 lid 1
  # geldt. Het model leest voor lid 7 uit richtlijn_2013_36_eu en
  # richtlijn_91_674_eeg, die niet in de corpus staan (bevinding 7 in 02).
  # Wacht op een besluit over die invoer.
  @wip
  Scenario: Beleggingsmaatschappij waarvoor artikel 401 lid 1 geldt
    Given the following parameters:
      | is_beleggingsmaatschappij_of_icbe | true |
      | artikel_401_lid_1_geldt           | true |
    When I evaluate "artikelen_395a_tot_en_met_397_niet_van_toepassing" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "artikelen_395a_tot_en_met_397_niet_van_toepassing" is true

  # Scenario 8 uit 02. MvT bij art. 398: "In het zevende lid worden naast
  # beursvennootschappen de overige organisaties van openbaar belang
  # uitgesloten van het gebruik van de vrijstellingen". Dit scenario draait:
  # onderdeel a staat vooraan en de engine leest de richtlijnen dan niet.
  Scenario: Beursvennootschap
    Given parameter "heeft_effecten_toegelaten_tot_handel_op_gereglementeerde_markt" is "true"
    When I evaluate "artikelen_395a_tot_en_met_397_niet_van_toepassing" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "artikelen_395a_tot_en_met_397_niet_van_toepassing" is true
