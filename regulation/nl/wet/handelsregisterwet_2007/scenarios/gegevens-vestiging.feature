# Scenario's uit de toelichting (werkdocument 02-scope-bepaling, traject
# kvk-kandidaten-a88b8416). Herkomst: MvT Handelsregisterwet 2007
# (Kamerstukken II 30656, nr. 3). Rekendatum 1 maart 2026 (besluit van het team).
Feature: Gegevens over een vestiging in het handelsregister

  Background:
    Given the calculation date is "2026-03-01"

  # Scenario 1. MvT: "Een onderneming zal altijd ten minste één vestiging
  # hebben." en "Aan elke vestiging wordt een nummer toegekend."
  Scenario: Eerste vestiging van een onderneming
    Given the following parameters:
      | heeft_meerdere_vestigingen | false |
    When I evaluate outputs "op_te_nemen_gegevens_vestiging, hoofdvestiging_of_hoofdnederzetting_wordt_opgenomen" of "handelsregisterwet_2007"
    Then the execution succeeds
    And output "op_te_nemen_gegevens_vestiging" equals '["een door de Kamer toegekend uniek nummer", "de handelsnaam of handelsnamen", "het post- en bezoekadres", "de datum van ingebruikname en beëindiging"]'
    And output "hoofdvestiging_of_hoofdnederzetting_wordt_opgenomen" is false

  # Scenario 3. MvT: "Indien er meerdere vestigingen zijn, wordt van de
  # onderneming gevraagd één hoofdvestiging te kiezen."
  Scenario: Onderneming met een tweede vestiging
    Given the following parameters:
      | heeft_meerdere_vestigingen | true |
    When I evaluate "hoofdvestiging_of_hoofdnederzetting_wordt_opgenomen" of "handelsregisterwet_2007"
    Then the execution succeeds
    And output "hoofdvestiging_of_hoofdnederzetting_wordt_opgenomen" is true

  # Scenario 4. MvT: "Artikel 12 geeft aan welke authentieke gegevens over
  # rechtspersonen in het register ingeschreven moeten worden, en 14 welke
  # gegevens over de vestiging van een rechtspersoon worden opgenomen."
  Scenario: Vestiging van een stichting zonder onderneming
    Given the following parameters:
      | aan_rechtspersoon_behoort_onderneming_toe | false |
      | rechtspersoon_heeft_meerdere_vestigingen  | false |
    When I evaluate outputs "op_te_nemen_gegevens_vestiging_rechtspersoon, hoofdvestiging_of_hoofdnederzetting_rechtspersoon_wordt_opgenomen" of "handelsregisterwet_2007"
    Then the execution succeeds
    And output "op_te_nemen_gegevens_vestiging_rechtspersoon" equals '["een door de Kamer toegekend uniek nummer", "de naam", "het post- en bezoekadres", "de datum van ingebruikname of beëindiging"]'
    And output "hoofdvestiging_of_hoofdnederzetting_rechtspersoon_wordt_opgenomen" is false

  # Eigen scenario bij scenario 4, uit de wettekst van art. 14 lid 1 ("waaraan
  # geen onderneming toebehoort"): behoort er wel een onderneming toe, dan
  # schrijft lid 1 niets voor; dan geldt art. 11.
  Scenario: Rechtspersoon met een onderneming valt niet onder artikel 14 lid 1
    Given the following parameters:
      | aan_rechtspersoon_behoort_onderneming_toe | true  |
      | rechtspersoon_heeft_meerdere_vestigingen  | false |
    When I evaluate "op_te_nemen_gegevens_vestiging_rechtspersoon" of "handelsregisterwet_2007"
    Then the execution succeeds
    And output "op_te_nemen_gegevens_vestiging_rechtspersoon" is absent
