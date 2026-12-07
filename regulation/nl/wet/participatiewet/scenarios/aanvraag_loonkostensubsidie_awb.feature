Feature: De aanvraag om loonkostensubsidie, met de Awb erop

  Background:
    Given the calculation date is "2026-07-01"
    Given law "algemene_wet_bestuursrecht" is loaded

  Scenario: Een volledige aanvraag geeft de toets van 4:2 en de beslistermijn van 4:13 (uitkomst heeft_recht_op_lks)
    Given parameter "bsn" is 999990301
    Given parameter "behoort_tot_doelgroep_lks" is "true"
    Given parameter "kan_minimumloon_niet_verdienen" is "true"
    Given parameter "datum_aanvraag_lks" is "null"
    Given parameter "datum_einde_deelname_onderwijs_lid_2_a" is "null"
    Given parameter "datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b" is "null"
    Given parameter "volgde_onderwijs_zonder_startkwalificatie_leerwerktraject" is "false"
    Given parameter "is_wsw_dienstbetrekking" is "false"
    Given parameter "loonwaarde_percentage" is 70
    Given parameter "overeengekomen_arbeidsduur_uren_per_week" is 36
    Given parameter "werkgever_is_voornemens_dienstbetrekking_aan_te_gaan" is "true"
    Given parameter "dienstbetrekking_is_tot_stand_gekomen" is "true"
    Given parameter "college_heeft_loonwaarde_vastgesteld" is "true"
    Given parameter "vaststelling_loonwaarde_blijft_achterwege" is "false"
    Given parameter "datum_aanvang_dienstbetrekking" is "2026-06-01"
    Given parameter "aanvraag_ondertekend" is "true"
    Given parameter "naam_aanvrager" is "Werkgever B.V."
    Given parameter "adres_aanvrager" is "Voorbeeldstraat 1"
    Given parameter "dagtekening" is "2026-05-29"
    Given parameter "gevraagde_beschikking" is "loonkostensubsidie"
    Given parameter "datum_ontvangst" is "2026-06-01"
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    Then output "heeft_recht_op_lks" is true

  Scenario: Een volledige aanvraag geeft de toets van 4:2 en de beslistermijn van 4:13 (uitkomst hoogte_lks_eurocent_per_maand)
    Given parameter "bsn" is 999990301
    Given parameter "behoort_tot_doelgroep_lks" is "true"
    Given parameter "kan_minimumloon_niet_verdienen" is "true"
    Given parameter "datum_aanvraag_lks" is "null"
    Given parameter "datum_einde_deelname_onderwijs_lid_2_a" is "null"
    Given parameter "datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b" is "null"
    Given parameter "volgde_onderwijs_zonder_startkwalificatie_leerwerktraject" is "false"
    Given parameter "is_wsw_dienstbetrekking" is "false"
    Given parameter "loonwaarde_percentage" is 60
    Given parameter "overeengekomen_arbeidsduur_uren_per_week" is 36
    Given parameter "werkgever_is_voornemens_dienstbetrekking_aan_te_gaan" is "true"
    Given parameter "dienstbetrekking_is_tot_stand_gekomen" is "true"
    Given parameter "college_heeft_loonwaarde_vastgesteld" is "true"
    Given parameter "vaststelling_loonwaarde_blijft_achterwege" is "false"
    Given parameter "datum_aanvang_dienstbetrekking" is "2026-06-01"
    Given parameter "aanvraag_ondertekend" is "true"
    Given parameter "naam_aanvrager" is "Werkgever B.V."
    Given parameter "adres_aanvrager" is "Voorbeeldstraat 1"
    Given parameter "dagtekening" is "2026-05-29"
    Given parameter "gevraagde_beschikking" is "loonkostensubsidie"
    Given parameter "datum_ontvangst" is "2026-06-01"
    When I evaluate "hoogte_lks_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    Then output "hoogte_lks_eurocent_per_maand" equals 100958.4

  Scenario: Een volledige aanvraag geeft de toets van 4:2 en de beslistermijn van 4:13 (uitkomst aanvraag_bevat_wat_artikel_4_2_eist)
    Given parameter "bsn" is 999990301
    Given parameter "behoort_tot_doelgroep_lks" is "true"
    Given parameter "kan_minimumloon_niet_verdienen" is "true"
    Given parameter "datum_aanvraag_lks" is "null"
    Given parameter "datum_einde_deelname_onderwijs_lid_2_a" is "null"
    Given parameter "datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b" is "null"
    Given parameter "volgde_onderwijs_zonder_startkwalificatie_leerwerktraject" is "false"
    Given parameter "is_wsw_dienstbetrekking" is "false"
    Given parameter "loonwaarde_percentage" is 60
    Given parameter "overeengekomen_arbeidsduur_uren_per_week" is 36
    Given parameter "werkgever_is_voornemens_dienstbetrekking_aan_te_gaan" is "true"
    Given parameter "dienstbetrekking_is_tot_stand_gekomen" is "true"
    Given parameter "college_heeft_loonwaarde_vastgesteld" is "true"
    Given parameter "vaststelling_loonwaarde_blijft_achterwege" is "false"
    Given parameter "datum_aanvang_dienstbetrekking" is "2026-06-01"
    Given parameter "aanvraag_ondertekend" is "true"
    Given parameter "naam_aanvrager" is "Werkgever B.V."
    Given parameter "adres_aanvrager" is "Voorbeeldstraat 1"
    Given parameter "dagtekening" is "2026-05-29"
    Given parameter "gevraagde_beschikking" is "loonkostensubsidie"
    Given parameter "datum_ontvangst" is "2026-06-01"
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    Then output "aanvraag_bevat_wat_artikel_4_2_eist" is true
    And output "aanvraag_bevat_wat_artikel_4_2_eist" has reactive provenance

  Scenario: Een volledige aanvraag geeft de toets van 4:2 en de beslistermijn van 4:13 (uitkomst redelijke_beslistermijn_einddatum)
    Given parameter "bsn" is 999990301
    Given parameter "behoort_tot_doelgroep_lks" is "true"
    Given parameter "kan_minimumloon_niet_verdienen" is "true"
    Given parameter "datum_aanvraag_lks" is "null"
    Given parameter "datum_einde_deelname_onderwijs_lid_2_a" is "null"
    Given parameter "datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b" is "null"
    Given parameter "volgde_onderwijs_zonder_startkwalificatie_leerwerktraject" is "false"
    Given parameter "is_wsw_dienstbetrekking" is "false"
    Given parameter "loonwaarde_percentage" is 60
    Given parameter "overeengekomen_arbeidsduur_uren_per_week" is 36
    Given parameter "werkgever_is_voornemens_dienstbetrekking_aan_te_gaan" is "true"
    Given parameter "dienstbetrekking_is_tot_stand_gekomen" is "true"
    Given parameter "college_heeft_loonwaarde_vastgesteld" is "true"
    Given parameter "vaststelling_loonwaarde_blijft_achterwege" is "false"
    Given parameter "datum_aanvang_dienstbetrekking" is "2026-06-01"
    Given parameter "aanvraag_ondertekend" is "true"
    Given parameter "naam_aanvrager" is "Werkgever B.V."
    Given parameter "adres_aanvrager" is "Voorbeeldstraat 1"
    Given parameter "dagtekening" is "2026-05-29"
    Given parameter "gevraagde_beschikking" is "loonkostensubsidie"
    Given parameter "datum_ontvangst" is "2026-06-01"
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    Then output "redelijke_beslistermijn_einddatum" equals "2026-07-27"
    And output "redelijke_beslistermijn_einddatum" has reactive provenance

  Scenario: Zonder ondertekening bevat de aanvraag niet wat 4:2 eist
    Given parameter "bsn" is 999990301
    Given parameter "behoort_tot_doelgroep_lks" is "true"
    Given parameter "kan_minimumloon_niet_verdienen" is "true"
    Given parameter "datum_aanvraag_lks" is "null"
    Given parameter "datum_einde_deelname_onderwijs_lid_2_a" is "null"
    Given parameter "datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b" is "null"
    Given parameter "volgde_onderwijs_zonder_startkwalificatie_leerwerktraject" is "false"
    Given parameter "is_wsw_dienstbetrekking" is "false"
    Given parameter "loonwaarde_percentage" is 60
    Given parameter "overeengekomen_arbeidsduur_uren_per_week" is 36
    Given parameter "werkgever_is_voornemens_dienstbetrekking_aan_te_gaan" is "true"
    Given parameter "dienstbetrekking_is_tot_stand_gekomen" is "true"
    Given parameter "college_heeft_loonwaarde_vastgesteld" is "true"
    Given parameter "vaststelling_loonwaarde_blijft_achterwege" is "false"
    Given parameter "datum_aanvang_dienstbetrekking" is "2026-06-01"
    Given parameter "aanvraag_ondertekend" is "false"
    Given parameter "naam_aanvrager" is "Werkgever B.V."
    Given parameter "adres_aanvrager" is "Voorbeeldstraat 1"
    Given parameter "dagtekening" is "2026-05-29"
    Given parameter "gevraagde_beschikking" is "loonkostensubsidie"
    Given parameter "datum_ontvangst" is "2026-06-01"
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    Then output "aanvraag_bevat_wat_artikel_4_2_eist" is false
