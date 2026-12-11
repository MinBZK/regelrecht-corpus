# BW 2:395a: micro-rechtspersoon.
# Herkomst per scenario: werkdocument 02-pakket-afbakening.md van het traject
# kvk-deponeringscheck. Bedragen in eurocent. De rekendatum is nog niet
# gekozen; 2026-07-01 is de ingangsdatum van de gebruikte versie.
Feature: BW 2:395a micro-rechtspersoon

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
      | boekjaar_volgnummer | 5 |
      | voldoet_op_balansdatum_eerste_boekjaar_aan_vereisten_artikel_395a | false |
      | is_beleggingsmaatschappij_of_icbe | false |
      | artikel_401_lid_1_geldt | false |
      | heeft_effecten_toegelaten_tot_handel_op_gereglementeerde_markt | false |
      | is_participatieonderneming | false |
      | is_kredietinstelling | false |
      | is_instelling_als_bedoeld_in_artikel_2_lid_5 | false |
      | is_verzekeringsonderneming | false |

  # Scenario 1 uit 02. MvT 34 176 nr. 3 bij art. 395a: "op twee opeenvolgende
  # balansdata aan twee van deze drie drempels voldoet".
  Scenario: Drie vereisten op twee opeenvolgende balansdata
    When I evaluate outputs "voldoet_aan_vereisten_huidige_balansdatum, voldoet_aan_vereisten_vorige_balansdatum, is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "voldoet_aan_vereisten_huidige_balansdatum" is true
    Then output "voldoet_aan_vereisten_vorige_balansdatum" is true
    Then output "is_micro_rechtspersoon" is true

  # Scenario 1 uit 02, lid 1: "twee of drie van de volgende vereisten".
  Scenario: Twee van de drie vereisten volstaan
    Given the following parameters:
      | activa_huidige_balansdatum | 40000000 |
      | activa_vorige_balansdatum  | 40000000 |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is true

  # Eigen scenario, lid 1: bij één vereiste is niet voldaan.
  Scenario: Eén van de drie vereisten volstaat niet
    Given the following parameters:
      | activa_huidige_balansdatum  | 40000000 |
      | activa_vorige_balansdatum   | 40000000 |
      | netto_omzet_huidig_boekjaar | 80000000 |
      | netto_omzet_vorig_boekjaar  | 80000000 |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is false

  # Eigen scenario's, lid 1 onder a, b en c: de grenzen. Op de ene balansdatum
  # is aan alle drie de vereisten voldaan; op de andere is één ander vereiste
  # niet vervuld, zodat het vereiste op de grens beslist. "Niet meer dan"
  # (onder a en b) telt de grens mee; "minder dan 10" (onder c) niet.
  # Bevinding 3 uit 02: de MvT schrijft "maximaal tien werknemers"; de
  # scenario's volgen de wettekst.
  Scenario Outline: Grens van lid 1 op de huidige balansdatum: <geval>
    Given the following parameters:
      | activa_huidige_balansdatum                  | <activa>     |
      | netto_omzet_huidig_boekjaar                 | <omzet>      |
      | gemiddeld_aantal_werknemers_huidig_boekjaar | <werknemers> |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is <micro>

    Examples:
      | geval                          | activa   | omzet    | werknemers | micro |
      | activa op de grens             | 35000000 | 80000000 | 5          | true  |
      | activa één cent boven de grens | 35000001 | 80000000 | 5          | false |
      | omzet op de grens              | 40000000 | 70000000 | 5          | true  |
      | omzet één cent boven de grens  | 40000000 | 70000001 | 5          | false |
      | negen werknemers               | 40000000 | 60000000 | 9          | true  |
      | tien werknemers                | 40000000 | 60000000 | 10         | false |

  Scenario Outline: Grens van lid 1 op de vorige balansdatum: <geval>
    Given the following parameters:
      | activa_vorige_balansdatum                  | <activa>     |
      | netto_omzet_vorig_boekjaar                 | <omzet>      |
      | gemiddeld_aantal_werknemers_vorig_boekjaar | <werknemers> |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is <micro>

    Examples:
      | geval                          | activa   | omzet    | werknemers | micro |
      | activa op de grens             | 35000000 | 80000000 | 5          | true  |
      | activa één cent boven de grens | 35000001 | 80000000 | 5          | false |
      | omzet op de grens              | 40000000 | 70000000 | 5          | true  |
      | omzet één cent boven de grens  | 40000000 | 70000001 | 5          | false |
      | negen werknemers               | 40000000 | 60000000 | 9          | true  |
      | tien werknemers                | 40000000 | 60000000 | 10         | false |

  # Eigen scenario's, lid 1: "twee of drie van de volgende vereisten". Met één
  # vervuld vereiste op een balansdatum is niet voldaan, welk vereiste het
  # ook is.
  Scenario Outline: Eén vervuld vereiste op de huidige balansdatum: <geval>
    Given the following parameters:
      | activa_huidige_balansdatum                  | <activa>     |
      | netto_omzet_huidig_boekjaar                 | <omzet>      |
      | gemiddeld_aantal_werknemers_huidig_boekjaar | <werknemers> |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is false

    Examples:
      | geval             | activa   | omzet    | werknemers |
      | alleen activa     | 30000000 | 80000000 | 12         |
      | alleen omzet      | 40000000 | 60000000 | 12         |
      | alleen werknemers | 40000000 | 80000000 | 5          |

  Scenario Outline: Eén vervuld vereiste op de vorige balansdatum: <geval>
    Given the following parameters:
      | activa_vorige_balansdatum                  | <activa>     |
      | netto_omzet_vorig_boekjaar                 | <omzet>      |
      | gemiddeld_aantal_werknemers_vorig_boekjaar | <werknemers> |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is false

    Examples:
      | geval             | activa   | omzet    | werknemers |
      | alleen activa     | 30000000 | 80000000 | 12         |
      | alleen omzet      | 40000000 | 60000000 | 12         |
      | alleen werknemers | 40000000 | 80000000 | 5          |

  # Eigen scenario's, lid 1: "zonder onderbreking nadien op twee opeenvolgende
  # balansdata". Deze twee gevallen hangen niet af van de rechtsvraag in
  # bevinding 2: wie micro was en blijft voldoen, blijft micro; wie op twee
  # opeenvolgende balansdata niet voldoet, is het niet meer.
  Scenario: Was micro en voldoet op beide balansdata
    Given parameter "was_micro_rechtspersoon_vorige_balansdatum" is "true"
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is true

  Scenario: Was micro en voldoet op twee opeenvolgende balansdata niet
    Given the following parameters:
      | activa_huidige_balansdatum                 | 40000000 |
      | activa_vorige_balansdatum                  | 40000000 |
      | netto_omzet_huidig_boekjaar                | 80000000 |
      | netto_omzet_vorig_boekjaar                 | 80000000 |
      | was_micro_rechtspersoon_vorige_balansdatum | true     |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is false

  # Eigen scenario, lid 1: "op twee opeenvolgende balansdata". Alleen op de
  # huidige balansdatum voldaan, en de status gold nog niet.
  Scenario: Eén balansdatum volstaat niet voor wie nog geen micro was
    Given the following parameters:
      | activa_vorige_balansdatum  | 40000000 |
      | netto_omzet_vorig_boekjaar | 80000000 |
    When I evaluate outputs "voldoet_aan_vereisten_huidige_balansdatum, voldoet_aan_vereisten_vorige_balansdatum, is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "voldoet_aan_vereisten_huidige_balansdatum" is true
    Then output "voldoet_aan_vereisten_vorige_balansdatum" is false
    Then output "is_micro_rechtspersoon" is false

  # Scenario 6 uit 02. MvT bij art. 395a: "In het tweede lid is geregeld dat de
  # drempelwaarden op geconsolideerde basis worden gemeten." Lid 2 tweede zin:
  # "Dit geldt niet, indien de rechtspersoon artikel 408 toepast." Per regel
  # brengt het cijfer van de groepsmaatschappijen één vereiste boven de grens,
  # terwijl een ander vereiste al niet vervuld is.
  Scenario Outline: Groepscijfers op de huidige balansdatum: <geval>
    Given the following parameters:
      | activa_huidige_balansdatum                       | <activa>        |
      | netto_omzet_huidig_boekjaar                      | <omzet>         |
      | activa_groepsmaatschappijen_huidige_balansdatum  | <groep_activa>  |
      | netto_omzet_groepsmaatschappijen_huidig_boekjaar | <groep_omzet>   |
      | werknemers_groepsmaatschappijen_huidig_boekjaar  | <groep_werkn>   |
      | past_artikel_408_toe                             | <artikel_408>   |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is <micro>

    Examples:
      | geval                            | activa   | omzet    | groep_activa | groep_omzet | groep_werkn | artikel_408 | micro |
      | activa van de groep tellen mee   | 30000000 | 80000000 | 10000000     | 0           | 0           | false       | false |
      | activa, artikel 408 toegepast    | 30000000 | 80000000 | 10000000     | 0           | 0           | true        | true  |
      | omzet van de groep telt mee      | 40000000 | 60000000 | 0            | 20000000    | 0           | false       | false |
      | omzet, artikel 408 toegepast     | 40000000 | 60000000 | 0            | 20000000    | 0           | true        | true  |
      | werknemers van de groep tellen mee | 40000000 | 60000000 | 0          | 0           | 5           | false       | false |
      | werknemers, artikel 408 toegepast | 40000000 | 60000000 | 0           | 0           | 5           | true        | true  |

  Scenario Outline: Groepscijfers op de vorige balansdatum: <geval>
    Given the following parameters:
      | activa_vorige_balansdatum                       | <activa>        |
      | netto_omzet_vorig_boekjaar                      | <omzet>         |
      | activa_groepsmaatschappijen_vorige_balansdatum  | <groep_activa>  |
      | netto_omzet_groepsmaatschappijen_vorig_boekjaar | <groep_omzet>   |
      | werknemers_groepsmaatschappijen_vorig_boekjaar  | <groep_werkn>   |
      | past_artikel_408_toe                            | <artikel_408>   |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is <micro>

    Examples:
      | geval                            | activa   | omzet    | groep_activa | groep_omzet | groep_werkn | artikel_408 | micro |
      | activa van de groep tellen mee   | 30000000 | 80000000 | 10000000     | 0           | 0           | false       | false |
      | activa, artikel 408 toegepast    | 30000000 | 80000000 | 10000000     | 0           | 0           | true        | true  |
      | omzet van de groep telt mee      | 40000000 | 60000000 | 0            | 20000000    | 0           | false       | false |
      | omzet, artikel 408 toegepast     | 40000000 | 60000000 | 0            | 20000000    | 0           | true        | true  |
      | werknemers van de groep tellen mee | 40000000 | 60000000 | 0          | 0           | 5           | false       | false |
      | werknemers, artikel 408 toegepast | 40000000 | 60000000 | 0           | 0           | 5           | true        | true  |

  # Scenario 9 uit 02. MvT bij art. 395a: "De publicatieplicht van artikel 394
  # is beperkt tot de balansinformatie".
  Scenario: Een micro-rechtspersoon maakt alleen de beperkte balans openbaar
    When I evaluate "openbaarmaking_beperkt_tot_beperkte_balans" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "openbaarmaking_beperkt_tot_beperkte_balans" is true

  # Scenario 9 uit 02, omgekeerd: wie geen micro is, heeft deze beperking niet.
  Scenario: Wie geen micro is, heeft de beperking van lid 8 niet
    Given the following parameters:
      | activa_huidige_balansdatum  | 40000000 |
      | activa_vorige_balansdatum   | 40000000 |
      | netto_omzet_huidig_boekjaar | 80000000 |
      | netto_omzet_vorig_boekjaar  | 80000000 |
    When I evaluate "openbaarmaking_beperkt_tot_beperkte_balans" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "openbaarmaking_beperkt_tot_beperkte_balans" is false

  # Scenario 5 en bevinding 1 uit 02. Stb. 2024, 52 art. 1 verhoogt de bedragen
  # tot € 450.000 en € 900.000. Het besluit staat niet in de corpus; het model
  # rekent met € 350.000 en € 700.000 uit de wettekst. Wacht op het oogsten van
  # het besluit en de koppeling van de bedragen.
  @wip
  Scenario: Verhoogde bedragen uit het besluit van 5 maart 2024
    Given the following parameters:
      | activa_huidige_balansdatum  | 40000000 |
      | activa_vorige_balansdatum   | 40000000 |
      | netto_omzet_huidig_boekjaar | 80000000 |
      | netto_omzet_vorig_boekjaar  | 80000000 |
      | gemiddeld_aantal_werknemers_huidig_boekjaar | 12 |
      | gemiddeld_aantal_werknemers_vorig_boekjaar  | 12 |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is true

  # Scenario 4 en bevinding 2 uit 02. De wettekst: "zonder onderbreking nadien
  # op twee opeenvolgende balansdata". Welk regime geldt in het jaar van de
  # eerste overschrijding, is een rechtsvraag voor de jurist. De verwachte
  # uitkomst hieronder is de lezing van het model en is niet vastgesteld.
  @wip
  Scenario: Eén jaar boven de grenzen na een jaar als micro
    Given the following parameters:
      | activa_huidige_balansdatum                 | 40000000 |
      | netto_omzet_huidig_boekjaar                | 80000000 |
      | was_micro_rechtspersoon_vorige_balansdatum | true     |
    When I evaluate "is_micro_rechtspersoon" of "burgerlijk_wetboek_boek_2"
    Then the execution succeeds
    Then output "is_micro_rechtspersoon" is true
