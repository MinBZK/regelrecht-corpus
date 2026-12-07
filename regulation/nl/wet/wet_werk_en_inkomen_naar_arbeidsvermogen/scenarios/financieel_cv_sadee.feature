Feature: Financieel CV, werkgever-perspectief, casus Sadee
  Als werkgever (MKB)
  Wil ik weten welke financiële voordelen ik krijg als ik Sadee aanneem
  Zodat ik een onderbouwd besluit kan nemen over het dienstverband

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
  # JC + WPA — Wet WIA artikel 35
  # KEY INSIGHT: lid 4.a sluit Wajong-gerechtigden uit van artikel 35-
  # voorzieningen. Werkgever die JC/WPA voor Sadee verwacht moet weten:
  # die loopt niet via WIA, maar via de Wajong-eigen voorzieningen van
  # art. 2:22 lid 2 onderdelen c en d; die zijn gemodelleerd en staan in
  # wet_arbeidsongeschiktheidsvoorziening_jonggehandicapten/scenarios/
  # financieel_cv_sadee.feature.
  Scenario: Sadee valt buiten WIA artikel 35 voor JC en WPA (lid 4.a Wajong) (uitkomst artikel_35_van_toepassing)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                        | 999990100 |
      | heeft_structurele_functionele_beperking    | true      |
      | heeft_arbeidsverhouding_of_voorbereiding   | true      |
      | is_wsw_werknemer                           | false     |
      | heeft_recht_op_arbeidsondersteuning_wajong | true      |
      | pwet_college_draagt_zorg_uitsluiting       | false     |
      | aanvraag_jobcoaching_ingediend             | true      |
      | aanvraag_werkplekaanpassing_ingediend      | true      |
      | ondersteuning_is_noodzakelijk_en_compenseert_beperkingen | true |
      | ondersteuning_is_in_overwegende_mate_op_individu_gericht | true |
      | voorziening_is_meeneembaar_en_individueel_afgestemd | true |
      | kosten_voorziening_eurocent | 250000 |
      | gezamenlijke_waarde_voorzieningen_kalenderjaar_eurocent | 250000 |
    When I evaluate "artikel_35_van_toepassing" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "artikel_35_van_toepassing" is false

  # ────────────────────────────────────────────────────────────────────
  # JC + WPA — Wet WIA artikel 35
  # KEY INSIGHT: lid 4.a sluit Wajong-gerechtigden uit van artikel 35-
  # voorzieningen. Werkgever die JC/WPA voor Sadee verwacht moet weten:
  # die loopt niet via WIA, maar via de Wajong-eigen voorzieningen van
  # art. 2:22 lid 2 onderdelen c en d; die zijn gemodelleerd en staan in
  # wet_arbeidsongeschiktheidsvoorziening_jonggehandicapten/scenarios/
  # financieel_cv_sadee.feature.
  Scenario: Sadee valt buiten WIA artikel 35 voor JC en WPA (lid 4.a Wajong) (uitkomst mag_jobcoaching_toekennen)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                        | 999990100 |
      | heeft_structurele_functionele_beperking    | true      |
      | heeft_arbeidsverhouding_of_voorbereiding   | true      |
      | is_wsw_werknemer                           | false     |
      | heeft_recht_op_arbeidsondersteuning_wajong | true      |
      | pwet_college_draagt_zorg_uitsluiting       | false     |
      | aanvraag_jobcoaching_ingediend             | true      |
      | aanvraag_werkplekaanpassing_ingediend      | true      |
      | ondersteuning_is_noodzakelijk_en_compenseert_beperkingen | true |
      | ondersteuning_is_in_overwegende_mate_op_individu_gericht | true |
      | voorziening_is_meeneembaar_en_individueel_afgestemd | true |
      | kosten_voorziening_eurocent | 250000 |
      | gezamenlijke_waarde_voorzieningen_kalenderjaar_eurocent | 250000 |
    When I evaluate "mag_jobcoaching_toekennen" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "mag_jobcoaching_toekennen" is false

  # ────────────────────────────────────────────────────────────────────
  # JC + WPA — Wet WIA artikel 35
  # KEY INSIGHT: lid 4.a sluit Wajong-gerechtigden uit van artikel 35-
  # voorzieningen. Werkgever die JC/WPA voor Sadee verwacht moet weten:
  # die loopt niet via WIA, maar via de Wajong-eigen voorzieningen van
  # art. 2:22 lid 2 onderdelen c en d; die zijn gemodelleerd en staan in
  # wet_arbeidsongeschiktheidsvoorziening_jonggehandicapten/scenarios/
  # financieel_cv_sadee.feature.
  Scenario: Sadee valt buiten WIA artikel 35 voor JC en WPA (lid 4.a Wajong) (uitkomst mag_werkplekaanpassing_toekennen)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                        | 999990100 |
      | heeft_structurele_functionele_beperking    | true      |
      | heeft_arbeidsverhouding_of_voorbereiding   | true      |
      | is_wsw_werknemer                           | false     |
      | heeft_recht_op_arbeidsondersteuning_wajong | true      |
      | pwet_college_draagt_zorg_uitsluiting       | false     |
      | aanvraag_jobcoaching_ingediend             | true      |
      | aanvraag_werkplekaanpassing_ingediend      | true      |
      | ondersteuning_is_noodzakelijk_en_compenseert_beperkingen | true |
      | ondersteuning_is_in_overwegende_mate_op_individu_gericht | true |
      | voorziening_is_meeneembaar_en_individueel_afgestemd | true |
      | kosten_voorziening_eurocent | 250000 |
      | gezamenlijke_waarde_voorzieningen_kalenderjaar_eurocent | 250000 |
    When I evaluate "mag_werkplekaanpassing_toekennen" of "wet_werk_en_inkomen_naar_arbeidsvermogen"
    Then the execution succeeds
    And output "mag_werkplekaanpassing_toekennen" is false
