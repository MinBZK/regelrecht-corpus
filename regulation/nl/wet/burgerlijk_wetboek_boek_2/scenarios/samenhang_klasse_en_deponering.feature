# Samenhang tussen BW 2:395a, 2:398 en 2:394.
# De drie modellen lezen niet uit elkaar: art. 395a gebruikt de uitkomsten
# van art. 398 niet, en art. 394 gebruikt de uitkomst van art. 395a lid 8
# niet. Deze scenario's beschrijven wat de wettekst in samenhang vraagt en
# staan op @wip tot die koppelingen in het regelwerk staan.
# Herkomst per scenario: werkdocument 02-pakket-afbakening.md van het traject
# kvk-deponeringscheck.
Feature: Samenhang bedrijfsklasse en deponering (BW 2:394, 2:395a, 2:398)

  # De modellen hebben untranslatables die nog niet zijn aanvaard
  # (accepted: false). In de standaardmodus weigert de engine dan het hele
  # artikel. Met "warn" rekent de engine door met het deel dat wel is vertaald.
  # Deze regel kan weg zodra over de untranslatables is beslist.
  Background:
    Given the untranslatable mode is "warn"
    Given the calculation date is "2026-07-01"
    Given the following parameters:
      | activa_huidige_balansdatum                       | 30000000 |
      | activa_vorige_balansdatum                        | 30000000 |
      | netto_omzet_huidig_boekjaar                      | 60000000 |
      | netto_omzet_vorig_boekjaar                       | 60000000 |
      | gemiddeld_aantal_werknemers_huidig_boekjaar      | 5        |
      | gemiddeld_aantal_werknemers_vorig_boekjaar       | 5        |
      | activa_groepsmaatschappijen_huidige_balansdatum  | 0        |
      | activa_groepsmaatschappijen_vorige_balansdatum   | 0        |
      | netto_omzet_groepsmaatschappijen_huidig_boekjaar | 0        |
      | netto_omzet_groepsmaatschappijen_vorig_boekjaar  | 0        |
      | werknemers_groepsmaatschappijen_huidig_boekjaar  | 0        |
      | werknemers_groepsmaatschappijen_vorig_boekjaar   | 0        |
      | past_artikel_408_toe                             | false    |
      | was_micro_rechtspersoon_vorige_balansdatum       | false    |
      | is_naamloze_vennootschap                         | false    |
      | past_fiscale_grondslagen_toe                     | false    |
      | past_alle_toepasselijke_fiscale_grondslagen_toe  | false    |

  # Scenario 2 uit 02. Art. 398 lid 1: art. 395a "geldt voor het eerste en
  # tweede boekjaar ook voor een rechtspersoon die op de balansdatum van het
  # eerste boekjaar aan de desbetreffende vereisten heeft voldaan". Een nieuwe
  # bv heeft geen vorige balansdatum. Ontbreekt: art. 395a leest de uitkomst
  # artikel_395a_geldt_op_grond_van_eerste_boekjaar van art. 398 niet, en
  # vraagt de cijfers van een vorige balansdatum als verplichte parameter.
  @wip
  Scenario: Nieuwe bv in het eerste boekjaar is micro op grond van artikel 398 lid 1
    Given the following parameters:
      | rsin                                                              | 001234567  |
      | boekjaar_volgnummer                                               | 1          |
      | balansdatum_eerste_boekjaar                                       | 2026-12-31 |
      | voldoet_op_balansdatum_eerste_boekjaar_aan_vereisten_artikel_395a | true       |
      | activa_vorige_balansdatum                                         | 40000000   |
      | netto_omzet_vorig_boekjaar                                        | 80000000   |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is true

  # Scenario 8 uit 02. Art. 398 lid 6: art. 395a "is niet van toepassing op een
  # participatieonderneming". Ontbreekt: art. 395a leest de uitkomst
  # artikel_395a_niet_van_toepassing van art. 398 niet.
  @wip
  Scenario: Participatieonderneming die naar de cijfers micro zou zijn
    Given the following parameters:
      | rsin                              | 001234567 |
      | is_participatieonderneming        | true      |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is false

  # Scenario 9 uit 02. Art. 395a lid 8: art. 394 "is slechts van toepassing
  # met betrekking tot een overeenkomstig leden 3 en 4 beperkte balans".
  # Ontbreekt: art. 394 leest openbaarmaking_beperkt_tot_beperkte_balans niet;
  # de plicht van lid 4 (bestuursverslag en overige gegevens) blijft voor een
  # micro-rechtspersoon staan.
  @wip
  Scenario: Micro-bv hoeft het bestuursverslag niet openbaar te maken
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
    When I evaluate outputs "is_micro_rechtspersoon, plicht_openbaarmaking_bestuursverslag_en_overige_gegevens" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is true
    Then output "plicht_openbaarmaking_bestuursverslag_en_overige_gegevens" is false
