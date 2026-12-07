Feature: Doelgroep loonkostensubsidie, Participatiewet artikel 6 lid 1 onderdeel e

  Background:
    Given the calculation date is "2026-07-01"

  Scenario: Koen valt onder de omschrijving van de doelgroep (uitkomst voldoet_aan_omschrijving_doelgroep_lks)
    Given parameter "bsn" is 999993653
    Given parameter "is_persoon_artikel_7_lid_1_a_of_7a" is "true"
    Given parameter "is_persoon_kring_ambtshalve_vaststelling" is "true"
    Given parameter "datum_vorige_aanvraag_doelgroepvaststelling" is "null"
    Given parameter "is_vastgesteld_kan_met_voltijdse_arbeid_minimumloon_niet_verdienen" is "true"
    Given parameter "heeft_mogelijkheden_tot_arbeidsparticipatie" is "true"
    Given parameter "is_persoon_artikel_10d_lid_2" is "false"
    When I evaluate "voldoet_aan_omschrijving_doelgroep_lks" of "participatiewet"
    Then the execution succeeds
    Then output "voldoet_aan_omschrijving_doelgroep_lks" is true

  Scenario: Koen valt onder de omschrijving van de doelgroep (uitkomst mag_op_aanvraag_vaststellen)
    Given parameter "bsn" is 999993653
    Given parameter "is_persoon_artikel_7_lid_1_a_of_7a" is "true"
    Given parameter "is_persoon_kring_ambtshalve_vaststelling" is "true"
    Given parameter "datum_vorige_aanvraag_doelgroepvaststelling" is "null"
    Given parameter "is_vastgesteld_kan_met_voltijdse_arbeid_minimumloon_niet_verdienen" is "true"
    Given parameter "heeft_mogelijkheden_tot_arbeidsparticipatie" is "true"
    Given parameter "is_persoon_artikel_10d_lid_2" is "false"
    When I evaluate "mag_op_aanvraag_vaststellen" of "participatiewet"
    Then the execution succeeds
    Then output "mag_op_aanvraag_vaststellen" is true

  Scenario: Koen valt onder de omschrijving van de doelgroep (uitkomst mag_ambtshalve_vaststellen)
    Given parameter "bsn" is 999993653
    Given parameter "is_persoon_artikel_7_lid_1_a_of_7a" is "true"
    Given parameter "is_persoon_kring_ambtshalve_vaststelling" is "true"
    Given parameter "datum_vorige_aanvraag_doelgroepvaststelling" is "null"
    Given parameter "is_vastgesteld_kan_met_voltijdse_arbeid_minimumloon_niet_verdienen" is "true"
    Given parameter "heeft_mogelijkheden_tot_arbeidsparticipatie" is "true"
    Given parameter "is_persoon_artikel_10d_lid_2" is "false"
    When I evaluate "mag_ambtshalve_vaststellen" of "participatiewet"
    Then the execution succeeds
    Then output "mag_ambtshalve_vaststellen" is true

  Scenario: Koen valt onder de omschrijving van de doelgroep (uitkomst aanvraag_is_toegestaan_lid_2)
    Given parameter "bsn" is 999993653
    Given parameter "is_persoon_artikel_7_lid_1_a_of_7a" is "true"
    Given parameter "is_persoon_kring_ambtshalve_vaststelling" is "true"
    Given parameter "datum_vorige_aanvraag_doelgroepvaststelling" is "null"
    Given parameter "is_vastgesteld_kan_met_voltijdse_arbeid_minimumloon_niet_verdienen" is "true"
    Given parameter "heeft_mogelijkheden_tot_arbeidsparticipatie" is "true"
    Given parameter "is_persoon_artikel_10d_lid_2" is "false"
    When I evaluate "aanvraag_is_toegestaan_lid_2" of "participatiewet"
    Then the execution succeeds
    Then output "aanvraag_is_toegestaan_lid_2" is true

  Scenario: Zonder mogelijkheden tot arbeidsparticipatie valt iemand erbuiten
    Given parameter "bsn" is 999993653
    Given parameter "is_persoon_artikel_7_lid_1_a_of_7a" is "true"
    Given parameter "is_persoon_kring_ambtshalve_vaststelling" is "true"
    Given parameter "datum_vorige_aanvraag_doelgroepvaststelling" is "null"
    Given parameter "is_vastgesteld_kan_met_voltijdse_arbeid_minimumloon_niet_verdienen" is "true"
    Given parameter "heeft_mogelijkheden_tot_arbeidsparticipatie" is "true"
    Given parameter "is_persoon_artikel_10d_lid_2" is "false"
    When I evaluate "voldoet_aan_omschrijving_doelgroep_lks" of "participatiewet"
    Then the execution succeeds
    Then output "voldoet_aan_omschrijving_doelgroep_lks" is false

  Scenario: Zolang het oordeel over de mogelijkheden ontbreekt, is er geen doelgroep
    Given parameter "bsn" is 999993653
    Given parameter "is_persoon_artikel_7_lid_1_a_of_7a" is "true"
    Given parameter "is_persoon_kring_ambtshalve_vaststelling" is "true"
    Given parameter "datum_vorige_aanvraag_doelgroepvaststelling" is "null"
    Given parameter "is_vastgesteld_kan_met_voltijdse_arbeid_minimumloon_niet_verdienen" is "true"
    Given parameter "heeft_mogelijkheden_tot_arbeidsparticipatie" is "null"
    Given parameter "is_persoon_artikel_10d_lid_2" is "false"
    When I evaluate "voldoet_aan_omschrijving_doelgroep_lks" of "participatiewet"
    Then the execution succeeds
    Then output "voldoet_aan_omschrijving_doelgroep_lks" is false

  Scenario: Wie onder artikel 10d lid 2 valt, hoort er ook zonder die mogelijkheden bij
    Given parameter "bsn" is 999993653
    Given parameter "is_persoon_artikel_7_lid_1_a_of_7a" is "true"
    Given parameter "is_persoon_kring_ambtshalve_vaststelling" is "true"
    Given parameter "datum_vorige_aanvraag_doelgroepvaststelling" is "null"
    Given parameter "is_vastgesteld_kan_met_voltijdse_arbeid_minimumloon_niet_verdienen" is "true"
    Given parameter "heeft_mogelijkheden_tot_arbeidsparticipatie" is "false"
    Given parameter "is_persoon_artikel_10d_lid_2" is "true"
    When I evaluate "voldoet_aan_omschrijving_doelgroep_lks" of "participatiewet"
    Then the execution succeeds
    Then output "voldoet_aan_omschrijving_doelgroep_lks" is true
