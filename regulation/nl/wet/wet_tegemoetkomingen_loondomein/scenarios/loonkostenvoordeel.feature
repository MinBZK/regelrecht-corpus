Feature: Loonkostenvoordeel (Wtl artikel 2.1 — vier categorieën)
  Als werkgever
  Wil ik weten op welk loonkostenvoordeel ik recht heb
  Zodat ik per uur tegemoetkoming krijg op de loonkosten van een
  werknemer uit een doelgroep

  # Bron: Wtl artikel 2.1 (verzoek), 2.5/2.9/2.13/2.17 (hoogte per
  # categorie), BWBR0037522. Peildatum 2024-01-01.
  #
  # 2024-tarieven:
  #   - oudere werknemer (a):           305 cent/uur, max 600000 cent
  #   - arbeidsgehandicapt (b):         305 cent/uur, max 600000 cent
  #   - banenafspraak (c):              101 cent/uur, max 200000 cent
  #   - herplaatsen arbeidsgehandicapt (d): 305 cent/uur, max 600000 cent
  #
  # Pensioengerechtigde leeftijd sluit alle vier categorieën uit
  # (art. 2.2 lid 2.a, 2.6 lid 3.a, 2.10 lid 2.a, 2.14 lid 2.a).

  Background:
    Given the calculation date is "2024-06-01"

  # Werknemer in categorie b (arbeidsgehandicapt), 2000 uur.
  # Bedrag = MIN(305 × 2000, 600000) = MIN(610000, 600000) = 600000.
  Scenario: Arbeidsgehandicapte werknemer met fulltime dienstverband krijgt LKV op maximum (uitkomst heeft_recht_op_lkv)
    Given the following parameters:
      | bsn                                          | 999990060 |
      | verloonde_uren                               | 2000      |
      | is_oudere_werknemer                          | false     |
      | is_arbeidsgehandicapte_werknemer             | true      |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "heeft_recht_op_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "heeft_recht_op_lkv" is true

  # Werknemer in categorie b (arbeidsgehandicapt), 2000 uur.
  # Bedrag = MIN(305 × 2000, 600000) = MIN(610000, 600000) = 600000.
  Scenario: Arbeidsgehandicapte werknemer met fulltime dienstverband krijgt LKV op maximum (uitkomst categorie_lkv)
    Given the following parameters:
      | bsn                                          | 999990060 |
      | verloonde_uren                               | 2000      |
      | is_oudere_werknemer                          | false     |
      | is_arbeidsgehandicapte_werknemer             | true      |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "categorie_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "categorie_lkv" equals "arbeidsgehandicapte_werknemer"

  # Werknemer in categorie b (arbeidsgehandicapt), 2000 uur.
  # Bedrag = MIN(305 × 2000, 600000) = MIN(610000, 600000) = 600000.
  Scenario: Arbeidsgehandicapte werknemer met fulltime dienstverband krijgt LKV op maximum (uitkomst bedrag_per_uur_eurocent)
    Given the following parameters:
      | bsn                                          | 999990060 |
      | verloonde_uren                               | 2000      |
      | is_oudere_werknemer                          | false     |
      | is_arbeidsgehandicapte_werknemer             | true      |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "bedrag_per_uur_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "bedrag_per_uur_eurocent" equals 305

  # Werknemer in categorie b (arbeidsgehandicapt), 2000 uur.
  # Bedrag = MIN(305 × 2000, 600000) = MIN(610000, 600000) = 600000.
  Scenario: Arbeidsgehandicapte werknemer met fulltime dienstverband krijgt LKV op maximum (uitkomst maximum_per_jaar_eurocent)
    Given the following parameters:
      | bsn                                          | 999990060 |
      | verloonde_uren                               | 2000      |
      | is_oudere_werknemer                          | false     |
      | is_arbeidsgehandicapte_werknemer             | true      |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "maximum_per_jaar_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "maximum_per_jaar_eurocent" equals 600000

  # Werknemer in categorie b (arbeidsgehandicapt), 2000 uur.
  # Bedrag = MIN(305 × 2000, 600000) = MIN(610000, 600000) = 600000.
  Scenario: Arbeidsgehandicapte werknemer met fulltime dienstverband krijgt LKV op maximum (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the following parameters:
      | bsn                                          | 999990060 |
      | verloonde_uren                               | 2000      |
      | is_oudere_werknemer                          | false     |
      | is_arbeidsgehandicapte_werknemer             | true      |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "hoogte_lkv_per_jaar_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "hoogte_lkv_per_jaar_eurocent" equals 600000

  # Werknemer in categorie c (banenafspraak), 1500 uur.
  # Bedrag = MIN(101 × 1500, 200000) = MIN(151500, 200000) = 151500.
  Scenario: Banenafspraak-werknemer krijgt LKV onder maximum (uitkomst heeft_recht_op_lkv)
    Given the following parameters:
      | bsn                                          | 999990061 |
      | verloonde_uren                               | 1500      |
      | is_oudere_werknemer                          | false     |
      | is_arbeidsgehandicapte_werknemer             | false     |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | true      |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "heeft_recht_op_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "heeft_recht_op_lkv" is true

  # Werknemer in categorie c (banenafspraak), 1500 uur.
  # Bedrag = MIN(101 × 1500, 200000) = MIN(151500, 200000) = 151500.
  Scenario: Banenafspraak-werknemer krijgt LKV onder maximum (uitkomst categorie_lkv)
    Given the following parameters:
      | bsn                                          | 999990061 |
      | verloonde_uren                               | 1500      |
      | is_oudere_werknemer                          | false     |
      | is_arbeidsgehandicapte_werknemer             | false     |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | true      |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "categorie_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "categorie_lkv" equals "banenafspraak"

  # Werknemer in categorie c (banenafspraak), 1500 uur.
  # Bedrag = MIN(101 × 1500, 200000) = MIN(151500, 200000) = 151500.
  Scenario: Banenafspraak-werknemer krijgt LKV onder maximum (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the following parameters:
      | bsn                                          | 999990061 |
      | verloonde_uren                               | 1500      |
      | is_oudere_werknemer                          | false     |
      | is_arbeidsgehandicapte_werknemer             | false     |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | true      |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "hoogte_lkv_per_jaar_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "hoogte_lkv_per_jaar_eurocent" equals 151500

  # Bij dubbele doelgroep: oudere wint volgens IF-volgorde.
  Scenario: Bij dubbele doelgroep wint oudere werknemer in IF-volgorde (uitkomst categorie_lkv)
    Given the following parameters:
      | bsn                                          | 999990062 |
      | verloonde_uren                               | 1500      |
      | is_oudere_werknemer                          | true      |
      | is_arbeidsgehandicapte_werknemer             | false     |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | true      |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "categorie_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "categorie_lkv" equals "oudere_werknemer"

  # Bij dubbele doelgroep: oudere wint volgens IF-volgorde.
  Scenario: Bij dubbele doelgroep wint oudere werknemer in IF-volgorde (uitkomst bedrag_per_uur_eurocent)
    Given the following parameters:
      | bsn                                          | 999990062 |
      | verloonde_uren                               | 1500      |
      | is_oudere_werknemer                          | true      |
      | is_arbeidsgehandicapte_werknemer             | false     |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | true      |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "bedrag_per_uur_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "bedrag_per_uur_eurocent" equals 305

  Scenario: Werknemer zonder doelgroepstatus heeft geen recht op LKV (uitkomst heeft_recht_op_lkv)
    Given the following parameters:
      | bsn                                          | 999990063 |
      | verloonde_uren                               | 1800      |
      | is_oudere_werknemer                          | false     |
      | is_arbeidsgehandicapte_werknemer             | false     |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "heeft_recht_op_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "heeft_recht_op_lkv" is false

  Scenario: Werknemer zonder doelgroepstatus heeft geen recht op LKV (uitkomst categorie_lkv)
    Given the following parameters:
      | bsn                                          | 999990063 |
      | verloonde_uren                               | 1800      |
      | is_oudere_werknemer                          | false     |
      | is_arbeidsgehandicapte_werknemer             | false     |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "categorie_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "categorie_lkv" equals "geen"

  Scenario: Werknemer zonder doelgroepstatus heeft geen recht op LKV (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the following parameters:
      | bsn                                          | 999990063 |
      | verloonde_uren                               | 1800      |
      | is_oudere_werknemer                          | false     |
      | is_arbeidsgehandicapte_werknemer             | false     |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "hoogte_lkv_per_jaar_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "hoogte_lkv_per_jaar_eurocent" equals 0

  Scenario: Zonder loonaangifte-verzoek (art. 2.1) geen recht (uitkomst heeft_recht_op_lkv)
    Given the following parameters:
      | bsn                                          | 999990064 |
      | verloonde_uren                               | 1500      |
      | is_oudere_werknemer                          | true      |
      | is_arbeidsgehandicapte_werknemer             | false     |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | false     |
    When I evaluate "heeft_recht_op_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "heeft_recht_op_lkv" is false

  Scenario: Zonder loonaangifte-verzoek (art. 2.1) geen recht (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the following parameters:
      | bsn                                          | 999990064 |
      | verloonde_uren                               | 1500      |
      | is_oudere_werknemer                          | true      |
      | is_arbeidsgehandicapte_werknemer             | false     |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | false     |
    When I evaluate "hoogte_lkv_per_jaar_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "hoogte_lkv_per_jaar_eurocent" equals 0

  # ── Anti-cumulatie art. 4.1 lid 3 (peildatum 2025) ──────────────────
  # Per 2025-01-01 is het LKV oudere werknemer verlaagd naar € 1,35/uur
  # (max € 2.600), terwijl arbeidsgehandicapt € 3,05/uur (max € 6.000)
  # blijft. Een werknemer die in BEIDE categorieën valt krijgt de
  # hoogste berekende tegemoetkoming (art. 4.1 lid 3): de arbeids-
  # gehandicapt-LKV (€ 6.000), niet de lagere oudere-LKV (€ 2.600). Met
  # de oude eerst-passende-IF-volgorde zou ten onrechte oudere zijn
  # geselecteerd. Peildatum 2025-06-01 overschrijft de Background.
  Scenario: Dubbele doelgroep 2025 — hoogste tegemoetkoming wint (art. 4.1.3) (uitkomst heeft_recht_op_lkv)
    Given the calculation date is "2025-06-01"
    And the following parameters:
      | bsn                                          | 999990066 |
      | verloonde_uren                               | 2000      |
      | is_oudere_werknemer                          | true      |
      | is_arbeidsgehandicapte_werknemer             | true      |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "heeft_recht_op_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "heeft_recht_op_lkv" is true

  # ── Anti-cumulatie art. 4.1 lid 3 (peildatum 2025) ──────────────────
  # Per 2025-01-01 is het LKV oudere werknemer verlaagd naar € 1,35/uur
  # (max € 2.600), terwijl arbeidsgehandicapt € 3,05/uur (max € 6.000)
  # blijft. Een werknemer die in BEIDE categorieën valt krijgt de
  # hoogste berekende tegemoetkoming (art. 4.1 lid 3): de arbeids-
  # gehandicapt-LKV (€ 6.000), niet de lagere oudere-LKV (€ 2.600). Met
  # de oude eerst-passende-IF-volgorde zou ten onrechte oudere zijn
  # geselecteerd. Peildatum 2025-06-01 overschrijft de Background.
  Scenario: Dubbele doelgroep 2025 — hoogste tegemoetkoming wint (art. 4.1.3) (uitkomst categorie_lkv)
    Given the calculation date is "2025-06-01"
    And the following parameters:
      | bsn                                          | 999990066 |
      | verloonde_uren                               | 2000      |
      | is_oudere_werknemer                          | true      |
      | is_arbeidsgehandicapte_werknemer             | true      |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "categorie_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "categorie_lkv" equals "arbeidsgehandicapte_werknemer"

  # ── Anti-cumulatie art. 4.1 lid 3 (peildatum 2025) ──────────────────
  # Per 2025-01-01 is het LKV oudere werknemer verlaagd naar € 1,35/uur
  # (max € 2.600), terwijl arbeidsgehandicapt € 3,05/uur (max € 6.000)
  # blijft. Een werknemer die in BEIDE categorieën valt krijgt de
  # hoogste berekende tegemoetkoming (art. 4.1 lid 3): de arbeids-
  # gehandicapt-LKV (€ 6.000), niet de lagere oudere-LKV (€ 2.600). Met
  # de oude eerst-passende-IF-volgorde zou ten onrechte oudere zijn
  # geselecteerd. Peildatum 2025-06-01 overschrijft de Background.
  Scenario: Dubbele doelgroep 2025 — hoogste tegemoetkoming wint (art. 4.1.3) (uitkomst tegemoetkoming_oudere_eurocent)
    Given the calculation date is "2025-06-01"
    And the following parameters:
      | bsn                                          | 999990066 |
      | verloonde_uren                               | 2000      |
      | is_oudere_werknemer                          | true      |
      | is_arbeidsgehandicapte_werknemer             | true      |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "tegemoetkoming_oudere_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "tegemoetkoming_oudere_eurocent" equals 260000

  # ── Anti-cumulatie art. 4.1 lid 3 (peildatum 2025) ──────────────────
  # Per 2025-01-01 is het LKV oudere werknemer verlaagd naar € 1,35/uur
  # (max € 2.600), terwijl arbeidsgehandicapt € 3,05/uur (max € 6.000)
  # blijft. Een werknemer die in BEIDE categorieën valt krijgt de
  # hoogste berekende tegemoetkoming (art. 4.1 lid 3): de arbeids-
  # gehandicapt-LKV (€ 6.000), niet de lagere oudere-LKV (€ 2.600). Met
  # de oude eerst-passende-IF-volgorde zou ten onrechte oudere zijn
  # geselecteerd. Peildatum 2025-06-01 overschrijft de Background.
  Scenario: Dubbele doelgroep 2025 — hoogste tegemoetkoming wint (art. 4.1.3) (uitkomst tegemoetkoming_arbeidsgehandicapte_eurocent)
    Given the calculation date is "2025-06-01"
    And the following parameters:
      | bsn                                          | 999990066 |
      | verloonde_uren                               | 2000      |
      | is_oudere_werknemer                          | true      |
      | is_arbeidsgehandicapte_werknemer             | true      |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "tegemoetkoming_arbeidsgehandicapte_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "tegemoetkoming_arbeidsgehandicapte_eurocent" equals 600000

  # ── Anti-cumulatie art. 4.1 lid 3 (peildatum 2025) ──────────────────
  # Per 2025-01-01 is het LKV oudere werknemer verlaagd naar € 1,35/uur
  # (max € 2.600), terwijl arbeidsgehandicapt € 3,05/uur (max € 6.000)
  # blijft. Een werknemer die in BEIDE categorieën valt krijgt de
  # hoogste berekende tegemoetkoming (art. 4.1 lid 3): de arbeids-
  # gehandicapt-LKV (€ 6.000), niet de lagere oudere-LKV (€ 2.600). Met
  # de oude eerst-passende-IF-volgorde zou ten onrechte oudere zijn
  # geselecteerd. Peildatum 2025-06-01 overschrijft de Background.
  Scenario: Dubbele doelgroep 2025 — hoogste tegemoetkoming wint (art. 4.1.3) (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the calculation date is "2025-06-01"
    And the following parameters:
      | bsn                                          | 999990066 |
      | verloonde_uren                               | 2000      |
      | is_oudere_werknemer                          | true      |
      | is_arbeidsgehandicapte_werknemer             | true      |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | false     |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "hoogte_lkv_per_jaar_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "hoogte_lkv_per_jaar_eurocent" equals 600000

  # Pensioengerechtigde werknemer is uitgesloten van alle vier
  # categorieën (art. 2.2 lid 2.a / 2.6 lid 3.a / 2.10 lid 2.a /
  # 2.14 lid 2.a).
  Scenario: Pensioengerechtigde oudere werknemer is uitgesloten van LKV (uitkomst heeft_recht_op_lkv)
    Given the following parameters:
      | bsn                                          | 999990065 |
      | verloonde_uren                               | 1500      |
      | is_oudere_werknemer                          | true      |
      | is_arbeidsgehandicapte_werknemer             | false     |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | true      |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "heeft_recht_op_lkv" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "heeft_recht_op_lkv" is false

  # Pensioengerechtigde werknemer is uitgesloten van alle vier
  # categorieën (art. 2.2 lid 2.a / 2.6 lid 3.a / 2.10 lid 2.a /
  # 2.14 lid 2.a).
  Scenario: Pensioengerechtigde oudere werknemer is uitgesloten van LKV (uitkomst hoogte_lkv_per_jaar_eurocent)
    Given the following parameters:
      | bsn                                          | 999990065 |
      | verloonde_uren                               | 1500      |
      | is_oudere_werknemer                          | true      |
      | is_arbeidsgehandicapte_werknemer             | false     |
      | is_herplaatsen_arbeidsgehandicapte           | false     |
      | is_doelgroep_banenafspraak                   | false     |
      | heeft_pensioengerechtigde_leeftijd_bereikt   | true      |
      | heeft_loonaangifte_verzoek_ingediend         | true      |
    When I evaluate "hoogte_lkv_per_jaar_eurocent" of "wet_tegemoetkomingen_loondomein"
    Then the execution succeeds
    And output "hoogte_lkv_per_jaar_eurocent" equals 0
