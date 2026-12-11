# Bevindingen en rondes (10-12-2026)

Dit werkdocument zet alle bevindingen van het traject in één lijst en legt vast welke controles en rondes zijn gedaan. De uitwerking staat in de andere werkdocumenten; hier staat per bevinding het gewicht, de plek in de wet, de stand en wie aan zet is.

De vorm volgt de testbaan uit de proef met validatie en attestatie van regelrecht (PR 2180, concept). Daar heeft elke bevinding een gewicht:

- **Fout**: het regelwerk geeft een uitkomst die de wet niet geeft, of kan niet worden uitgevoerd. Een fout houdt vaststelling tegen.
- **Gat**: een deel is niet gemodelleerd, niet getoetst of niet onderbouwd. Een gat wordt gedicht, of vastgelegd als bewuste keuze met een reden.
- **Rechtsvraag**: de wettekst laat ruimte. Een rechtsvraag houdt niet tegen; zij gaat open mee tot de jurist heeft beslist.

## Stand in het kort

- **5 fouten**: 2 hersteld op 11 december 2026 (F-01 en F-02), 3 open. De check kan in deze stand niet worden vastgesteld.
- **10 gaten**: 9 open, 1 vastgelegd als bewuste keuze.
- **11 rechtsvragen**, alle open. Er is nog geen jurist aangewezen.

## Controles

- **Tekst tegen de officiële bron: met bevinding.** Art. 2:394 en 2:398 in de corpus zijn gelijk aan de officiële tekst (toestand 2026-07-01, opgehaald op 10 december 2026 bij `repository.officiele-overheidspublicaties.nl`; vergeleken zonder opmaak en leestekens). Bij art. 2:395a lid 1 ontbreekt in de corpus een redactionele aanvulling uit de bron (G-01).
- **Schema: geslaagd** voor de drie artikelen (schema v0.5.6). Het hele bestand kan niet worden gevalideerd door de grootte (F-05).
- **Typecontrole: 5 bevindingen** op 10 december (F-02); na het herstel van 11 december geen.
- **Verwijzingen naar andere regelingen: 9 wijzen naar niets** (F-03).
- **Terugherleiden naar de tekst: met bevindingen.** Alle 59 rekenstappen noemen een artikel en een lid. Eén verplicht gegeven wordt niet gebruikt (G-08). Enkele gegevens hebben geen eigen grond in de tekst en zijn aannames van het model: de twee sleutels, de peildatum van art. 2:394, het volgnummer van het boekjaar, de status van het vorige jaar, het voldoen op de eerste balansdatum en het gelden van art. 2:401 lid 1.
- **Toets aan de wettekst: met bevindingen.** Zie `04-analyse-toets-aan-de-wettekst`.
- **Scenario's: 76 groen, 9 geparkeerd.** Lokaal, op een ingekorte kopie. Zie `05-testbaan-scenarios-en-mutatietest`.
- **Mutatietest: 83 van 133 gevangen.** Zie `05-testbaan-scenarios-en-mutatietest`.
- **Begrippen over wetten heen: niet gedaan.** Speelt bij "micro" in het BW tegenover de Europese mkb-definitie uit de use case.
- **Dekking uit het spoor van de engine: niet gedaan** (G-10).

## Fouten

### F-01: de drie artikelen grijpen in de wet op elkaar in, de modellen niet

- **Plek.** BW 2:398 lid 1, 3, 6 en 7; 2:395a lid 8; 2:394 lid 4.
- **Wat.** Een nieuwe bv in het eerste boekjaar wordt niet als micro aangemerkt, een participatieonderneming wel, en een micro-bv houdt de plicht om het bestuursverslag openbaar te maken.
- **Blijkt uit.** Drie scenario's in samenhang worden rood.
- **Aan zet.** Modelleur, in de editor.
- **Stand.** Hersteld op 11 december 2026. Art. 2:395a leest van 2:398 de uitkomsten `artikel_395a_geldt_op_grond_van_eerste_boekjaar` en `artikel_395a_niet_van_toepassing`; art. 2:394 leest van 2:395a de uitkomst `openbaarmaking_beperkt_tot_beperkte_balans`. De drie scenario's in samenhang zijn groen. De koppeling bevat twee lezingen die niet zijn vastgesteld (R-10 en R-11). Art. 2:398 lid 2 (besluit van de algemene vergadering) is niet gekoppeld. Wie 2:395a of 2:394 lid 4 uitrekent, geeft nu ook de negen feiten van 2:398 op; ontbreekt er een, dan stopt de engine met `Variable not found`.
- **Meer.** `04-analyse-toets-aan-de-wettekst`, modelfout 1 en 2.

### F-02: vijf uitkomsten kunnen leeg blijven zonder dat het model dat aangeeft

- **Plek.** BW 2:394 lid 1 en lid 2; 2:398 lid 5.
- **Wat.** De engine weigert de hele wet bij het laden.
- **Blijkt uit.** De typecontrole van regelrecht, code N3, vijf meldingen.
- **Aan zet.** Modelleur.
- **Stand.** Hersteld op 11 december 2026, commit `bac29491189`: de vijf uitkomsten hebben `nullable: true`.
- **Meer.** `04-analyse-toets-aan-de-wettekst`, modelfout 3.

### F-03: negen verwijzingen naar uitkomsten die geen regeling levert

- **Plek.** BW 2:394 lid 1 (Handelsregisterwet 2007) en lid 8 (Wet op het financieel toezicht); 2:398 lid 6 en 7 (drie Europese richtlijnen).
- **Wat.** Deze onderdelen kunnen niet worden uitgevoerd. De richtlijnen staan niet in de corpus; de twee wetten hebben geen model.
- **Blijkt uit.** De controle op verwijzingen van regelrecht: negen hangende verwijzingen.
- **Aan zet.** Team beslist of het een aangeleverd feit wordt (voorstel in `02-pakket-afbakening`); daarna de modelleur.
- **Meer.** `04-analyse-toets-aan-de-wettekst`, modelfout 4.

### F-04: het model rekent voor micro met € 350.000 en € 700.000

- **Plek.** BW 2:395a lid 1 onder a en b; besluit van 5 maart 2024 (Stb. 2024, 52), art. 1.
- **Wat.** Het besluit verhoogt de bedragen tot € 450.000 en € 900.000. De officiële tekst van het artikel noemt nog € 350.000 en € 700.000, met de redactionele aanvulling "per 13 maart 2024: € 450.000" en hetzelfde voor € 900.000. Het model volgt de tekst zonder die aanvulling.
- **Blijkt uit.** De vergelijking met de officiële bron; het scenario met de verhoogde bedragen wordt rood.
- **Aan zet.** Jurist: welke bedragen gelden en op welke grondslag (R-04). Team: hoe het bedrag in de corpus komt (G-04). Tot dan volgt het regelwerk de artikeltekst; of dit een fout blijft, hangt af van het antwoord op R-04.

### F-05: de engine weigert BW Boek 2 om de grootte

- **Plek.** Het bestand van BW Boek 2, 1.257.144 bytes; de grens is 1.000.000.
- **Wat.** Geen scenario kan op de wet van de branch draaien, in de editor niet en lokaal niet. Ook de validatie stopt hierop.
- **Aan zet.** Regelrecht; gemeld op 10 december 2026.
- **Meer.** `02-pakket-afbakening`, bevinding 8.

## Gaten

### G-01: de corpus mist een redactionele aanvulling uit de officiële tekst

- **Plek.** BW 2:395a lid 1 onder a en b.
- **Wat.** De officiële bron zet achter de bedragen een redactionele aanvulling met de bedragen die sinds 13 maart 2024 gelden. In de tekst in de corpus staat die niet. Wie alleen de corpus leest, ziet de verhoging niet.
- **Aan zet.** Regelrecht (het oogsten). Het weglaten is een bewuste keuze van de harvester: redactionele aanvullingen gelden daar niet als wettekst. Het gevolg voor bedragen die bij algemene maatregel van bestuur zijn gewijzigd, is nog te melden.

### G-02: art. 2:396 en 2:397 hebben geen model

- **Plek.** Klein en middelgroot.
- **Wat.** De check geeft nu alleen "micro of niet". De uitkomsten klein, middelgroot en groot ontbreken.
- **Aan zet.** Modelleur.

### G-03: de onderdelen die niet te vertalen zijn, zijn nog niet aanvaard

- **Plek.** Tien onderdelen: twee in 2:394, drie in 2:395a, vijf in 2:398.
- **Wat.** De engine weigert in de standaardmodus het artikel. De scenario's draaien in een modus die doorrekent.
- **Aan zet.** Jurist en team, per onderdeel.
- **Meer.** `04-analyse-toets-aan-de-wettekst`, modelfout 7.

### G-04: het besluit van 5 maart 2024 is niet te oogsten

- **Plek.** Stb. 2024, 52, art. 1 (bedragen voor micro) en art. 4 (boekjaren).
- **Wat.** Het besluit heeft in de wettenbank geen eigen nummer, voor zover na te gaan (titelzoekdienst van de wettenbank, 10 december 2026; de site zelf was niet bereikbaar). Het is verwerkt als wijziging van art. 2:395a, 2:396 en 2:397 per 13 maart 2024. Het kan daarom niet op de gewone manier worden geoogst; de bron is het Staatsblad. De bedragen voor klein en middelgroot staan daardoor in de artikeltekst. De bedragen voor micro en de regel over boekjaren staan alleen in het Staatsblad. De vier oudere besluiten over deze bedragen (1991, 1999, 2004, 2006) zijn nagelezen en zijn niet nodig.
- **Aan zet.** Team kiest: het besluit met de hand als regeling opnemen, de redactionele aanvulling bij het oogsten bewaren (G-01), of de waarden als vastgelegde keuze in het regelwerk. Hangt samen met F-04.

### G-05: de rekendatum is niet gekozen

- **Wat.** De scenario's gebruiken 1 juli 2026. Het besluit knoopt aan bij het begin van het boekjaar (`02-pakket-afbakening`, bevinding 5).
- **Aan zet.** Team.

### G-06: niet opgegeven is iets anders dan nee

- **Plek.** BW 2:398 lid 2.
- **Wat.** Zonder opgave over het besluit van de algemene vergadering is de uitkomst onbekend.
- **Aan zet.** Team: de check stelt de vraag altijd.
- **Meer.** `02-pakket-afbakening`, bevinding 12.

### G-07: de check vraagt wat het handelsregister al heeft

- **Plek.** Het balanstotaal van het vorige boekjaar en de rechtsvorm.
- **Wat.** In het model zijn het gegevens die de rechtspersoon opgeeft.
- **Aan zet.** Team; vraag aan KVK over de koppeling.
- **Meer.** `03-pakket-gegevens`.

### G-08: kleine punten in de modellen

- Het model van 2:398 vraagt de balansdatum van het eerste boekjaar en gebruikt die niet.
- Eén datum voor het besluit van de algemene vergadering over drie artikelen.
- De uitkomst voor lid 3 en lid 7 van 2:398 noemt alleen lid 3 als grondslag.
- Het model van 2:394 heeft een eigen peildatum naast de rekendatum.
- De modellen gebruiken twee sleutels: het KVK-nummer en het RSIN.
- **Aan zet.** Modelleur.

### G-09: leden zonder scenario's (vastgelegd als bewuste keuze)

- **Plek.** BW 2:394 lid 2 tweede volzin en lid 4 tot en met 8; 2:395a lid 4 tweede zin en lid 7; 2:398 lid 5.
- **Reden.** Buiten de afbakening (`02-pakket-afbakening`, onder "Uit" en "Nader bekijken"; `03-pakket-gegevens`, "Niet nodig").
- **Gevolg.** 36 opzettelijke fouten in deze leden blijven ongemerkt. Komt een lid binnen de afbakening, dan horen er scenario's bij.

### G-10: niet gemeten wat de scenario's niet raken

- **Wat.** De testbaan leest uit het spoor van de engine welke artikelen, uitkomsten en takken geen scenario raakt. Dat is hier niet gedaan; de mutatietest benadert het. BW Boek 2 heeft 630 artikelen, waarvan 3 met een model.
- **Aan zet.** Na F-02 en F-05.

## Rechtsvragen

- **R-01. Wanneer wisselt de klasse?** BW 2:395a lid 1, "zonder onderbreking nadien". `04`, vraag 1.
- **R-02. Gelden lid 7 en lid 8 van 2:395a alleen voor micro?** `04`, vraag 2.
- **R-03. Is de laatste dag voor het besluit van de algemene vergadering 30 juni of 1 juli?** BW 2:398 lid 2. `04`, vraag 3.
- **R-04. Gelden voor micro de bedragen uit de artikeltekst of die uit het besluit, op welke grondslag, en vanaf welk boekjaar?** BW 2:395a lid 1 en 2:398 lid 4; Stb. 2024, 52. `04`, vraag 4.
- **R-05. Blijft de plicht van 2:394 lid 2 bestaan na een late vaststelling?** `04`, vraag 5.
- **R-06. Mag de klasse waarin is gedeponeerd gelden als de status van het vorige boekjaar?** `03-pakket-gegevens`.
- **R-07. Volstaat doorverwijzen bij een bv in een groep?** BW 2:395a lid 2. `02-pakket-afbakening`.
- **R-08. Wat telt als netto-omzet en als gemiddeld aantal werknemers?** BW 2:377 lid 6 en 2:382. `02-pakket-afbakening`.
- **R-09. Wie aanvaardt de lezing?** De plicht is privaatrechtelijk; er is geen bestuursorgaan dat de lezing vaststelt. `02-pakket-afbakening`, "Wie beslist".
- **R-10. Gaat de uitsluiting van 2:398 lid 3, 6 en 7 voor de grond van het eerste boekjaar uit lid 1?** Het model laat de uitsluiting voorgaan. Niet vastgesteld.
- **R-11. Wat laat 2:395a lid 8 over van 2:394?** Het model schakelt voor een micro-rechtspersoon de plicht van 2:394 lid 4 uit (bestuursverslag en overige gegevens). De "gegevens onder a en e" van 2:392 lid 1 zijn niet apart gemodelleerd. Niet vastgesteld.

## Rondes

Een ronde is één keer alle scenario's draaien op een vaste stand van het regelwerk. De rondes hieronder zijn lokaal gereden op een ingekorte kopie (ronde 1 en 2 met één correctie; `05-testbaan-scenarios-en-mutatietest`). Het zijn daarmee geen vastgepinde rondes in de zin van de testbaan: er is geen manifest en de stand is niet die van de branch.

### Ronde 1, 10 december 2026 (opbouw)

- **Stand.** BW Boek 2 versie 2026-07-01, commit `56de87a8fd6`; engine `c9a122ff2`.
- **Scenario's.** 25 losse scenario's uit `02-pakket-afbakening`.
- **Verloop.** De wet laadde niet (F-02). Na de correctie in de kopie weigerde de engine de artikelen (G-03). In de modus die doorrekent: 24 van 25 groen; het scenario zonder opgave van een besluit gaf "onbekend" (G-06). Dat scenario is gesplitst in "geen besluit" en "niet opgegeven": 26 groen.
- **Mutatietest.** 35 van 133 gevangen. De scenario's voor de grenzen en voor de groep waren niet scherp genoeg: een fout op één balansdatum bleef verborgen achter de andere.

### Ronde 2, 10 december 2026 (inzicht)

- **Stand.** Als ronde 1.
- **Scenario's.** 85: de grenzen per vereiste en per balansdatum, de groep per cijfer, art. 2:396 en 2:397 in 2:398, en drie scenario's in samenhang.
- **Verloop.** 76 groen. 9 geparkeerd, waarvan 6 rood worden: de drie in samenhang (F-01), de verhoogde bedragen (F-04), de beleggingsmaatschappij en de wijze van deponeren (F-03).
- **Mutatietest.** 83 van 133 gevangen. Van de 50 andere: 36 buiten de afbakening (G-09), 10 geblokkeerd (F-03), 4 aan een rechtsvraag (R-01 en R-03).

### Ronde 3, 11 december 2026 (na herstel van F-01 en F-02)

- **Stand.** BW Boek 2 versie 2026-07-01 met de koppelingen en `nullable`; engine `c9a122ff2`. Ingekorte kopie zonder correctie; alleen de grootte wijkt af van de branch (F-05).
- **Scenario's.** 85. De drie scenario's in samenhang staan aan. Negen feiten van 2:398 staan in de achtergrond van drie scenariobestanden.
- **Verloop.** 79 groen. 6 geparkeerd: de verhoogde bedragen (F-04), de beleggingsmaatschappij en de wijze van deponeren (F-03), en drie aan een rechtsvraag (R-01 en R-03).
- **Mutatietest.** 93 van 136 gevangen (394: 17 van 43; 395a: 47 van 54; 398: 29 van 39). De 43 andere zijn niet opnieuw ingedeeld.

### Wat een volgende ronde nodig heeft

1. F-05 opgelost, zodat de ronde op het bestand van de branch rijdt.
2. Een antwoord op R-10 en R-11.
3. Een besluit over G-03, zodat de engine in de standaardmodus rekent.
