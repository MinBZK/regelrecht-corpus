Feature: Financieel CV, werknemer-perspectief, casus Koen
  Als werknemer (Pwet-doelgroep, banenafspraak)
  Wil ik weten welke voorzieningen en voordelen mijn nieuwe dienstverband
  meebrengt
  Zodat ik weet wat ik zelf kan aanvragen en welk financieel kader er
  voor mijn werkgever achter mijn dienstverband zit

  # Verticale slice door de Financieel CV vanuit werknemer-perspectief.
  # Sommige outputs zijn werkgever-voordelen (LKS, LKV) — die zijn voor
  # transparantie meegenomen: een werknemer mag weten wat de
  # gemeente/Belastingdienst aan zijn werkgever uitkeert om hem een
  # fatsoenlijk loon te kunnen geven.
  #
  # De engine-assertions zijn dezelfde als bij werkgever-perspectief.
  # Het persona-verschil zit in de presentatie-laag (brief-template),
  # die buiten scope is voor deze slice.
  #
  # Werknemerprofiel — Koen
  #   - 42 jaar (geboren 1984-03-15)
  #   - Pwet-uitkering, doelgroep banenafspraak
  #   - Geschatte loonwaarde 60% van WML
  #   - In dienst per 1 januari 2026 bij logistiek MKB via gemeente
  #   - €15 per uur × 32 uur per week × 52 weken
  #     = 1664 verloonde uren, jaarloon €24.960 (2.496.000 eurocent)
  #     (gecorrigeerd 25 oktober 2026: stond op €12, onder het
  #     minimumuurloon van €14,99 per 1 juli 2026.)
  #
  # Peildatum 2026-07-01: de machine_readable hangt op de
  # 2026-07-01-wetsversies, dus die peildatum laadt precies wat wij
  # hebben gemodelleerd. Kanttekening + drift-uitleg: zie
  # financieel_cv_sadee.feature.

  # ────────────────────────────────────────────────────────────────────
  # PP — WW artikel 76a
  # Koen heeft geen WW-uitkering (komt uit Pwet), dus deze route is niet
  # van toepassing.
  #
  # GECORRIGEERD 2026-09-02 na juristfeedback: hier stond dat
  # proefplaatsing "een WW-instrument" is en dat voor de Pwet "een ander
  # re-integratie-traject" geldt. Dat is onjuist — proefplaatsing staat
  # in vier wetten, met verschillende kaders:
  #
  #   WW art. 76a       — 6 maanden, WW-uitkering loopt door
  #   Wet WIA art. 37   — 6 maanden, sollicitatieplicht opgeschort
  #   Wajong art. 2:24  — 6 maanden, arbeidsondersteuning loopt door
  #   Pwet art. 8a.2.d  — 2 maanden, verlengbaar met maximaal 4
  #
  # Werknemer-relevantie: Koen kan wél op een proefplaats, maar via de
  # gemeente en in beginsel twee maanden in plaats van zes. Zie
  # participatiewet/scenarios/proefplaatsing.feature.
  Scenario: Koen kan geen proefplaatsing met behoud van uitkering aangaan zonder WW (uitkomst max_duur_proefplaatsing_maanden)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                            | 999990101 |
      | heeft_recht_op_ww_uitkering                    | false     |
      | in_staat_tot_werkzaamheden                     | true      |
      | aansprakelijkheidsverzekering_aanwezig         | true      |
      | niet_eerder_proefplaatsing_zelfde_werkgever    | true      |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden | true      |
      | einddatum_uitkeringsduur_hoofdstuk_ii | null |
      | dagen_ziekte_onderbreking_proefplaatsing | 0 |
      | datum_aanvang_proefplaatsing | null |
      | uwv_heeft_toestemming_verleend                 | false |
    When I evaluate "max_duur_proefplaatsing_maanden" of "werkloosheidswet"
    Then the execution succeeds
    And output "max_duur_proefplaatsing_maanden" equals 6

  # ────────────────────────────────────────────────────────────────────
  # PP — WW artikel 76a
  # Koen heeft geen WW-uitkering (komt uit Pwet), dus deze route is niet
  # van toepassing.
  #
  # GECORRIGEERD 2026-09-02 na juristfeedback: hier stond dat
  # proefplaatsing "een WW-instrument" is en dat voor de Pwet "een ander
  # re-integratie-traject" geldt. Dat is onjuist — proefplaatsing staat
  # in vier wetten, met verschillende kaders:
  #
  #   WW art. 76a       — 6 maanden, WW-uitkering loopt door
  #   Wet WIA art. 37   — 6 maanden, sollicitatieplicht opgeschort
  #   Wajong art. 2:24  — 6 maanden, arbeidsondersteuning loopt door
  #   Pwet art. 8a.2.d  — 2 maanden, verlengbaar met maximaal 4
  #
  # Werknemer-relevantie: Koen kan wél op een proefplaats, maar via de
  # gemeente en in beginsel twee maanden in plaats van zes. Zie
  # participatiewet/scenarios/proefplaatsing.feature.
  Scenario: Koen kan geen proefplaatsing met behoud van uitkering aangaan zonder WW (uitkomst uwv_mag_toestemming_verlenen)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                            | 999990101 |
      | heeft_recht_op_ww_uitkering                    | false     |
      | in_staat_tot_werkzaamheden                     | true      |
      | aansprakelijkheidsverzekering_aanwezig         | true      |
      | niet_eerder_proefplaatsing_zelfde_werkgever    | true      |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden | true      |
      | einddatum_uitkeringsduur_hoofdstuk_ii | null |
      | dagen_ziekte_onderbreking_proefplaatsing | 0 |
      | datum_aanvang_proefplaatsing | null |
      | uwv_heeft_toestemming_verleend                 | false |
    When I evaluate "uwv_mag_toestemming_verlenen" of "werkloosheidswet"
    Then the execution succeeds
    And output "uwv_mag_toestemming_verlenen" is false

  # ────────────────────────────────────────────────────────────────────
  # PP — WW artikel 76a
  # Koen heeft geen WW-uitkering (komt uit Pwet), dus deze route is niet
  # van toepassing.
  #
  # GECORRIGEERD 2026-09-02 na juristfeedback: hier stond dat
  # proefplaatsing "een WW-instrument" is en dat voor de Pwet "een ander
  # re-integratie-traject" geldt. Dat is onjuist — proefplaatsing staat
  # in vier wetten, met verschillende kaders:
  #
  #   WW art. 76a       — 6 maanden, WW-uitkering loopt door
  #   Wet WIA art. 37   — 6 maanden, sollicitatieplicht opgeschort
  #   Wajong art. 2:24  — 6 maanden, arbeidsondersteuning loopt door
  #   Pwet art. 8a.2.d  — 2 maanden, verlengbaar met maximaal 4
  #
  # Werknemer-relevantie: Koen kan wél op een proefplaats, maar via de
  # gemeente en in beginsel twee maanden in plaats van zes. Zie
  # participatiewet/scenarios/proefplaatsing.feature.
  Scenario: Koen kan geen proefplaatsing met behoud van uitkering aangaan zonder WW (uitkomst ww_uitkering_blijft_bestaan)
    Given the calculation date is "2026-07-01"
    And the following parameters:
      | bsn                                            | 999990101 |
      | heeft_recht_op_ww_uitkering                    | false     |
      | in_staat_tot_werkzaamheden                     | true      |
      | aansprakelijkheidsverzekering_aanwezig         | true      |
      | niet_eerder_proefplaatsing_zelfde_werkgever    | true      |
      | reeel_uitzicht_op_dienstbetrekking_zes_maanden | true      |
      | einddatum_uitkeringsduur_hoofdstuk_ii | null |
      | dagen_ziekte_onderbreking_proefplaatsing | 0 |
      | datum_aanvang_proefplaatsing | null |
      | uwv_heeft_toestemming_verleend                 | false |
    When I evaluate "ww_uitkering_blijft_bestaan" of "werkloosheidswet"
    Then the execution succeeds
    And output "ww_uitkering_blijft_bestaan" is false
