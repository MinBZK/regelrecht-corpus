# Scenario's uit de toelichting (werkdocument 02-scope-bepaling, traject
# kvk-kandidaten-a88b8416). Herkomst per scenario: NvT Handelsregisterbesluit
# 2008 (Stb. 2008, 240) of MvT Handelsregisterwet 2007 (Kamerstukken II 30656,
# nr. 3). Oordelen van de Kamer zijn aangeleverde feiten (besluit van het team,
# 8 december 2026). Rekendatum 1 maart 2026 (besluit van het team).
Feature: Opgave, inschrijving en weigering in het handelsregister

  Background:
    Given the calculation date is "2026-03-01"

  # Scenario 1. NvT art. 4: "Indien de kamer geen reden heeft om te twijfelen
  # aan de bevoegdheid van de persoon en de juistheid van de inschrijving,
  # wordt overgegaan tot inschrijving."
  Scenario: Eerste vestiging op het formulier, opgave van een bevoegde en juist
    Given the following parameters:
      | kamer_stemt_in_met_opgave_op_andere_wijze                                     | false |
      | plicht_tot_neerlegging_op_grond_van_richtlijn_68_151_eeg                      | false |
      | kamer_draagt_zorg_voor_elektronische_uitwisseling_op_grond_van_dienstenwet    | false |
      | kamer_draagt_zorg_voor_elektronische_uitwisseling_op_grond_van_artikel_19_wet | false |
      | onderzoek_naar_gelijkwaardige_eisen_reeds_verricht_in_nl_eu_of_eer            | false |
      | uit_eerder_onderzoek_blijkt_dat_opgave_aan_eisen_voldoet                      | false |
      | kamer_verricht_onderzoek                                                      | true  |
      | kamer_overtuigd_dat_opgave_door_bevoegde_is_gedaan                            | true  |
      | kamer_oordeelt_dat_opgave_juist_is                                            | true  |
    When I evaluate outputs "opgave_met_formulier_van_de_kamer_vereist, formulier_kosteloos_verkrijgbaar, kamer_moet_bevoegdheid_en_juistheid_opgave_onderzoeken, kamer_gaat_over_tot_inschrijving" of "handelsregisterbesluit_2008"
    Then the execution succeeds
    And output "opgave_met_formulier_van_de_kamer_vereist" is true
    And output "formulier_kosteloos_verkrijgbaar" is true
    And output "kamer_moet_bevoegdheid_en_juistheid_opgave_onderzoeken" is true
    And output "kamer_gaat_over_tot_inschrijving" is true

  # Scenario 1, art. 35: de aanvullende gegevens over de vestiging.
  Scenario: Eerste vestiging, de aanvullende gegevens worden opgenomen
    Given the following parameters:
      | telefoonnummer_vestiging                             | 070 1234567          |
      | e_mailadres_vestiging                                | info@voorbeeld.nl    |
      | internetadres_vestiging                              | www.voorbeeld.nl     |
      | korte_aanduiding_uitgeoefende_activiteiten_vestiging | bakkerij             |
    When I evaluate outputs "op_te_nemen_telefoonnummer_vestiging, op_te_nemen_korte_aanduiding_uitgeoefende_activiteiten_vestiging" of "handelsregisterbesluit_2008"
    Then the execution succeeds
    And output "op_te_nemen_telefoonnummer_vestiging" equals "070 1234567"
    And output "op_te_nemen_korte_aanduiding_uitgeoefende_activiteiten_vestiging" equals "bakkerij"

  # Scenario 2. NvT art. 3: "Een voorbeeld hiervan is een ontvangen
  # verhuisbericht van een onderneming."
  Scenario: Verhuisbericht als opgave, de Kamer stemt in
    Given the following parameters:
      | kamer_stemt_in_met_opgave_op_andere_wijze                                     | true  |
      | plicht_tot_neerlegging_op_grond_van_richtlijn_68_151_eeg                      | false |
      | kamer_draagt_zorg_voor_elektronische_uitwisseling_op_grond_van_dienstenwet    | false |
      | kamer_draagt_zorg_voor_elektronische_uitwisseling_op_grond_van_artikel_19_wet | false |
    When I evaluate "opgave_met_formulier_van_de_kamer_vereist" of "handelsregisterbesluit_2008"
    Then the execution succeeds
    And output "opgave_met_formulier_van_de_kamer_vereist" is false

  # Scenario 5. NvT art. 5: "De kamer moet in een dergelijk geval de
  # inschrijving weigeren."
  Scenario: Opgave door iemand die niet bevoegd is
    Given the following parameters:
      | onderzoek_naar_gelijkwaardige_eisen_reeds_verricht_in_nl_eu_of_eer            | false |
      | uit_eerder_onderzoek_blijkt_dat_opgave_aan_eisen_voldoet                      | false |
      | kamer_verricht_onderzoek                                                      | true  |
      | kamer_overtuigd_dat_opgave_door_bevoegde_is_gedaan                            | false |
      | kamer_oordeelt_dat_opgave_juist_is                                            | true  |
      | kamer_overtuigd_dat_opgave_afkomstig_is_van_bevoegd_persoon                   | false |
      | opgave_strijdig_met_wettelijk_voorschrift_recht_openbare_orde_of_goede_zeden  | false |
      | opgave_innerlijk_strijdig_of_onvolledig                                       | false |
      | opgave_strijdig_met_reeds_opgenomen_gegevens                                  | false |
      | opgave_strijdig_met_gegevens_uit_ander_basisregister                          | false |
      | kamer_heeft_gerede_twijfel_over_juistheid_opgave                              | false |
      | kamer_heeft_gelegenheid_gesteld_opgave_aan_te_vullen_of_te_wijzigen           | false |
      | terbeschikkingstelling_van_opgave_nodig                                       | false |
    When I evaluate outputs "kamer_gaat_over_tot_inschrijving, kamer_moet_inschrijving_weigeren" of "handelsregisterbesluit_2008"
    Then the execution succeeds
    And output "kamer_gaat_over_tot_inschrijving" is false
    And output "kamer_moet_inschrijving_weigeren" is true

  # Scenario 6. NvT art. 5: "Wanneer een gegeven, bijvoorbeeld een op een
  # bepaalde manier gespelde persoonsnaam, daarvan afwijkt, is de wijze waarop
  # het gegeven in de gemeentelijke basisadministratie staat leidend."
  Scenario: Een gegeven wijkt af van een ander basisregister
    Given the following parameters:
      | kamer_overtuigd_dat_opgave_afkomstig_is_van_bevoegd_persoon                   | true  |
      | opgave_strijdig_met_wettelijk_voorschrift_recht_openbare_orde_of_goede_zeden  | false |
      | opgave_innerlijk_strijdig_of_onvolledig                                       | false |
      | opgave_strijdig_met_reeds_opgenomen_gegevens                                  | false |
      | opgave_strijdig_met_gegevens_uit_ander_basisregister                          | true  |
      | kamer_heeft_gerede_twijfel_over_juistheid_opgave                              | false |
      | kamer_heeft_gelegenheid_gesteld_opgave_aan_te_vullen_of_te_wijzigen           | false |
      | terbeschikkingstelling_van_opgave_nodig                                       | false |
    When I evaluate outputs "kamer_moet_inschrijving_weigeren, kamer_mag_inschrijving_weigeren" of "handelsregisterbesluit_2008"
    Then the execution succeeds
    And output "kamer_moet_inschrijving_weigeren" is false
    And output "kamer_mag_inschrijving_weigeren" is true

  # Scenario 7. NvT art. 5 onder b: "indien de oprichtingsovereenkomst van een
  # vennootschap andere vennoten noemt dan degenen die opgegeven zijn op het
  # formulier". Lid 3: de Kamer stelt in de gelegenheid aan te vullen.
  Scenario: Onvolledige opgave, de Kamer stelt in de gelegenheid aan te vullen
    Given the following parameters:
      | kamer_overtuigd_dat_opgave_afkomstig_is_van_bevoegd_persoon                   | true  |
      | opgave_strijdig_met_wettelijk_voorschrift_recht_openbare_orde_of_goede_zeden  | false |
      | opgave_innerlijk_strijdig_of_onvolledig                                       | true  |
      | opgave_strijdig_met_reeds_opgenomen_gegevens                                  | false |
      | opgave_strijdig_met_gegevens_uit_ander_basisregister                          | false |
      | kamer_heeft_gerede_twijfel_over_juistheid_opgave                              | false |
      | kamer_heeft_gelegenheid_gesteld_opgave_aan_te_vullen_of_te_wijzigen           | true  |
      | terbeschikkingstelling_van_opgave_nodig                                       | true  |
    When I evaluate outputs "kamer_mag_inschrijving_weigeren, kamer_stelt_opgave_weer_ter_beschikking" of "handelsregisterbesluit_2008"
    Then the execution succeeds
    And output "kamer_mag_inschrijving_weigeren" is true
    And output "kamer_stelt_opgave_weer_ter_beschikking" is true

  # Scenario 8. NvT art. 5 onder c: "een opgave wordt ingediend betreffende de
  # uittreding van een bestuurder met een ingangsdatum die blijkens de
  # bestaande inschrijving ligt vóór de datum van diens benoeming."
  Scenario: Opgave botst met wat al is ingeschreven
    Given the following parameters:
      | kamer_overtuigd_dat_opgave_afkomstig_is_van_bevoegd_persoon                   | true  |
      | opgave_strijdig_met_wettelijk_voorschrift_recht_openbare_orde_of_goede_zeden  | false |
      | opgave_innerlijk_strijdig_of_onvolledig                                       | false |
      | opgave_strijdig_met_reeds_opgenomen_gegevens                                  | true  |
      | opgave_strijdig_met_gegevens_uit_ander_basisregister                          | false |
      | kamer_heeft_gerede_twijfel_over_juistheid_opgave                              | false |
      | kamer_heeft_gelegenheid_gesteld_opgave_aan_te_vullen_of_te_wijzigen           | false |
      | terbeschikkingstelling_van_opgave_nodig                                       | false |
    When I evaluate "kamer_mag_inschrijving_weigeren" of "handelsregisterbesluit_2008"
    Then the execution succeeds
    And output "kamer_mag_inschrijving_weigeren" is true

  # Scenario 9. NvT art. 4: "Voor dit onderzoek kan de kamer vragen om nadere
  # bewijsstukken." NvT art. 5: "Indien dit bewijs achterwege blijft of niet
  # overtuigend is, kan dit onderdeel worden ingeroepen."
  Scenario: Twijfel aan de juistheid, bewijsstukken blijven uit
    Given the following parameters:
      | onderzoek_naar_gelijkwaardige_eisen_reeds_verricht_in_nl_eu_of_eer            | false |
      | uit_eerder_onderzoek_blijkt_dat_opgave_aan_eisen_voldoet                      | false |
      | kamer_verricht_onderzoek                                                      | true  |
      | kamer_overtuigd_dat_opgave_door_bevoegde_is_gedaan                            | true  |
      | kamer_oordeelt_dat_opgave_juist_is                                            | false |
      | kamer_overtuigd_dat_opgave_afkomstig_is_van_bevoegd_persoon                   | true  |
      | opgave_strijdig_met_wettelijk_voorschrift_recht_openbare_orde_of_goede_zeden  | false |
      | opgave_innerlijk_strijdig_of_onvolledig                                       | false |
      | opgave_strijdig_met_reeds_opgenomen_gegevens                                  | false |
      | opgave_strijdig_met_gegevens_uit_ander_basisregister                          | false |
      | kamer_heeft_gerede_twijfel_over_juistheid_opgave                              | true  |
      | kamer_heeft_gelegenheid_gesteld_opgave_aan_te_vullen_of_te_wijzigen           | false |
      | terbeschikkingstelling_van_opgave_nodig                                       | false |
    When I evaluate outputs "kamer_mag_nadere_bewijsstukken_vragen, kamer_gaat_over_tot_inschrijving, kamer_mag_inschrijving_weigeren" of "handelsregisterbesluit_2008"
    Then the execution succeeds
    And output "kamer_mag_nadere_bewijsstukken_vragen" is true
    And output "kamer_gaat_over_tot_inschrijving" is false
    And output "kamer_mag_inschrijving_weigeren" is true

  # Scenario 10. NvT art. 5: "Een dergelijke weigering is een besluit in de
  # zin van de Algemene wet bestuursrecht, waartegen bezwaar en beroep
  # openstaan." De weigering is een beschikking; de Awb (versie 2026-01-01,
  # PDR 01) haakt aan: motivering (art. 3:46) en bezwaartermijn (art. 6:7,
  # "zes weken").
  Scenario: Weigering is een besluit waartegen bezwaar openstaat
    Given law "algemene_wet_bestuursrecht" is loaded
    Given the following parameters:
      | kamer_overtuigd_dat_opgave_afkomstig_is_van_bevoegd_persoon                   | false |
      | opgave_strijdig_met_wettelijk_voorschrift_recht_openbare_orde_of_goede_zeden  | false |
      | opgave_innerlijk_strijdig_of_onvolledig                                       | false |
      | opgave_strijdig_met_reeds_opgenomen_gegevens                                  | false |
      | opgave_strijdig_met_gegevens_uit_ander_basisregister                          | false |
      | kamer_heeft_gerede_twijfel_over_juistheid_opgave                              | false |
      | kamer_heeft_gelegenheid_gesteld_opgave_aan_te_vullen_of_te_wijzigen           | false |
      | terbeschikkingstelling_van_opgave_nodig                                       | false |
    When I evaluate "kamer_moet_inschrijving_weigeren" of "handelsregisterbesluit_2008"
    Then the execution succeeds
    And output "kamer_moet_inschrijving_weigeren" is true
    And output "motivering_vereist" is true
    And output "bezwaartermijn_weken" equals 6
