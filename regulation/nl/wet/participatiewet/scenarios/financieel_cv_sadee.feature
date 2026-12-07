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
  # LKS — Participatiewet artikel 10c + 10d
  # Sadee zit niet in de Pwet-doelgroep (zij heeft Wajong, geen
  # bijstand). LKS is een gemeente-instrument voor Pwet-doelgroep met
  # loonwaarde < 100%, dus niet van toepassing.
  Scenario: Sadee komt niet in aanmerking voor LKS, want geen Pwet-doelgroep (uitkomst heeft_recht_op_lks)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                 | 999990100 |
      | behoort_tot_doelgroep_lks                           | false     |
      | kan_minimumloon_niet_verdienen                      | true      |
      | datum_aanvraag_lks | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a | null |
      # Sadee heeft Wajong en geen bijstand (juristdoorloop 2026-09-02); geen van
      # de drie routes van lid 2 is op haar van toepassing.
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false |
      | is_wsw_dienstbetrekking                             | false     |
      | loonwaarde_percentage | 70 |
      | overeengekomen_arbeidsduur_uren_per_week            | 32        |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan | false |
      | dienstbetrekking_is_tot_stand_gekomen | false |
      | college_heeft_loonwaarde_vastgesteld | false |
      | vaststelling_loonwaarde_blijft_achterwege | false |
      | datum_aanvang_dienstbetrekking | 2026-01-01 |
    When I evaluate "heeft_recht_op_lks" of "participatiewet"
    Then the execution succeeds
    And output "heeft_recht_op_lks" is false

  # ────────────────────────────────────────────────────────────────────
  # LKS — Participatiewet artikel 10c + 10d
  # Sadee zit niet in de Pwet-doelgroep (zij heeft Wajong, geen
  # bijstand). LKS is een gemeente-instrument voor Pwet-doelgroep met
  # loonwaarde < 100%, dus niet van toepassing.
  Scenario: Sadee komt niet in aanmerking voor LKS, want geen Pwet-doelgroep (uitkomst hoogte_lks_voltijd_eurocent_per_maand)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                 | 999990100 |
      | behoort_tot_doelgroep_lks                           | false     |
      | kan_minimumloon_niet_verdienen                      | true      |
      | datum_aanvraag_lks | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a | null |
      # Sadee heeft Wajong en geen bijstand (juristdoorloop 2026-09-02); geen van
      # de drie routes van lid 2 is op haar van toepassing.
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false |
      | is_wsw_dienstbetrekking                             | false     |
      | loonwaarde_percentage | 70 |
      | overeengekomen_arbeidsduur_uren_per_week            | 32        |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan | false |
      | dienstbetrekking_is_tot_stand_gekomen | false |
      | college_heeft_loonwaarde_vastgesteld | false |
      | vaststelling_loonwaarde_blijft_achterwege | false |
      | datum_aanvang_dienstbetrekking | 2026-01-01 |
    When I evaluate "hoogte_lks_voltijd_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_voltijd_eurocent_per_maand" equals 0

  # ────────────────────────────────────────────────────────────────────
  # LKS — Participatiewet artikel 10c + 10d
  # Sadee zit niet in de Pwet-doelgroep (zij heeft Wajong, geen
  # bijstand). LKS is een gemeente-instrument voor Pwet-doelgroep met
  # loonwaarde < 100%, dus niet van toepassing.
  Scenario: Sadee komt niet in aanmerking voor LKS, want geen Pwet-doelgroep (uitkomst hoogte_lks_eurocent_per_maand)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                                 | 999990100 |
      | behoort_tot_doelgroep_lks                           | false     |
      | kan_minimumloon_niet_verdienen                      | true      |
      | datum_aanvraag_lks | 2026-02-01 |
      | datum_einde_deelname_onderwijs_lid_2_a | null |
      # Sadee heeft Wajong en geen bijstand (juristdoorloop 2026-09-02); geen van
      # de drie routes van lid 2 is op haar van toepassing.
      | datum_laatst_persoon_7_lid_1_a_of_7a_lid_2_b | null |
      | volgde_onderwijs_zonder_startkwalificatie_leerwerktraject | false |
      | is_wsw_dienstbetrekking                             | false     |
      | loonwaarde_percentage | 70 |
      | overeengekomen_arbeidsduur_uren_per_week            | 32        |
      | werkgever_is_voornemens_dienstbetrekking_aan_te_gaan | false |
      | dienstbetrekking_is_tot_stand_gekomen | false |
      | college_heeft_loonwaarde_vastgesteld | false |
      | vaststelling_loonwaarde_blijft_achterwege | false |
      | datum_aanvang_dienstbetrekking | 2026-01-01 |
    When I evaluate "hoogte_lks_eurocent_per_maand" of "participatiewet"
    Then the execution succeeds
    And output "hoogte_lks_eurocent_per_maand" equals 0
