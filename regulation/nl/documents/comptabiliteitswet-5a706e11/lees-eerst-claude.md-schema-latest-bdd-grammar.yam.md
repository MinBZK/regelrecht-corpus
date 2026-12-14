Lees eerst `CLAUDE.md`, `schema/latest`, `bdd/grammar.yaml` en een bestaand voorbeeld in `corpus/regulation/` om onze exacte RegelRecht YAML-structuur, Gherkin BDD-syntax en Vue 3 PoC-opzet te volgen.

Wij bouwen een nieuwe PoC binnen deze repository voor de **Zero-Person Bedrijfsvoering van de Nederlandse Digitale Dienst (NLDD)**: `frontend-poc-nldd-bedrijfsvoering/` + bijbehorende regelwerken in `corpus/regulation/nldd/`.

Voer de volgende stappen uit volgens de standaarden van deze repo:

### 1. Regelwerken in `corpus/regulation/nldd/` (Conform `schema/latest`)
Maak de volgende vier modulaire RegelRecht YAML-regelwerken aan (inclusief exacte bronverwijzingen voor de explanation trail):
1. `cw2016_beheer_en_privaatrecht.yaml`: De kernregels uit Hoofdstuk 4 van de Comptabiliteitswet 2016 (begrotingsautorisatie, privaatrechtelijke rechtshandelingen / voorhangdrempel Art. 4.7) en Regeling financieel beheer (functiescheiding: aanvrager != vaststeller prestatie).
2. `rbv_kas_verplichtingen.yaml`: De regels voor het Kas-Verplichtingenstelsel (KV) onder EZK (scheiding verplichtingenmoment vs. kasmoment, interdepartementale verrekeningen binnen de Staat: vrij van aanbesteding en BTW, en versiebeheer voor RBV 2026 vs. RBV 2027).
3. `nldd_bedrijfsvoering_profiel.yaml`: Onze organisatie-specifieke regels:
   - **Portfolio Stage-Gates:** Fase `1_VERKENNING` (max 0,2 FTE eigen personeel, €0 verplichtingen), Fase `2_DEKKING_EN_OPDRACHT` (1 centrale opdrachtgever `DG_DSO` + dekking vanuit geldschieters vereist), Fase `3_REALISATIE` (uitvoering), Fase `4_AFGEROND` (openstaande verplichtingen == 0).
   - **Personeel & Insourcing:** Eigen NLDD-ambtenaren lopen via EZK-apparaatsbudget (`kv_effect = 0`, label `TIJDELIJK_KADER` in 2026/2027 en `STRUCTUREEL_APPARAAT_EZK` vanaf `2028-01-01`). Externe insourcing loopt uitsluitend via `ODI_FIXED_PRICE` binnen het geldschietersbudget.
   - **Verantwoording naar rato:** Verdeling van kasuitgaven, verplichtingen en *in-kind* HOT-waarde naar rato van inleg per geldschieter.

### 2. Gherkin BDD-Testscenario's (`corpus/regulation/nldd/scenarios/`)
Schrijf sluitende `.feature` bestanden (conform `bdd/grammar.yaml`) die:
- Een geldig NLDD-doorbraaktraject (bijv. *Digitale Identiteit Wallet* met geldschieters Gemeente Utrecht, BZK en EZK) door alle 4 portfolio-fasen heen testen.
- Een ODI Fixed-Price opdracht van €600k goedkeuren, en een tweede van €500k blokkeren wegens overschrijding van het geldschietersbudget (€1.000k).
- Een betaalopdracht (3-way match) blokkeren als `aanvrager_id == vaststeller_id` (functiescheiding) en vrijgeven als ze verschillen.
- De transitie naar structureel apparaatsbudget op peildatum `2028-01-01` valideren.
Draai `just bdd` om te verifiëren dat alle scenario's groen slagen op onze Rust-engine!

### 3. Frontend PoC (`frontend-poc-nldd-bedrijfsvoering/`)
Maak een nieuwe Vue 3 + Vite PoC aan (naar voorbeeld van `frontend-poc-invulhulp/` en gebruikmakend van `packages/frontend-shared` en de WASM-versie van `packages/engine/` zodat de regels direct client-side en met volledige explanation trail draaien!):
- **Tab 1: Portfolio Funnel & Stage-Gates** (4 fasen van Verkenning t/m Afgerond, voortgang, stoplicht, tijdreis-schakelaar 2026 vs. 2028).
- **Tab 2: Zero-Person Uitvoering** (Live eigen medewerkers toewijzen, ODI Fixed-Price opdrachten plaatsen, mijlpalen opleveren & betalen met live WASM RegelRecht-toetsing en explanation trail).
- **Tab 3: Dwarsdoorsnedes & Verantwoording** (Overzichten per geldschieter, per medewerker/ODI-team, de formele verantwoordingslijn naar EZK DG DSO/FEZ, én één-klik PDF/Excel-export).
- **Tab 4: Meerjarenraming 2026–2030** (Scenario-sliders voor groei richting structurele financiering in 2028).
- **AI Controller zijpaneel ("Vraag het de Controller"):** Een chatpaneel dat de actuele cijfers en de WASM explanation trails meegeeft aan Claude om bestuursvragen te beantwoorden.

Begin met het inspecteren van `CLAUDE.md` en `schema/latest` en bouw eerst de YAML-regelwerken + BDD-tests zodat `just bdd` slaagt.



