# Toets aan de wettekst (10-12-2026)

Dit werkdocument legt de drie modellen op de branch naast de wettekst: BW 2:394, 2:395a en 2:398. Per lid staat wat de wet zegt, wat het model doet en of die twee overeenkomen. Het is geschreven voor de jurist en de beleidsmedewerker; de namen uit het regelwerk staan alleen waar de modelleur ze nodig heeft.

## Wat dit document is

Een model is een vertaling van een wetsartikel naar regels die een computer kan uitvoeren. Deze toets vraagt per lid: staat in het model wat in de wettekst staat?

- De wettekst is de maatstaf. De toelichting legt uit en is geen norm.
- Volgt het model de wettekst en is de uitkomst toch vreemd, dan wordt het model niet aangepast. Het punt staat hier als vraag.
- Laat de wettekst twee lezingen toe, dan kiest dit document geen lezing. De vraag gaat naar de jurist.

Elke bevinding valt in één van drie soorten:

- **Modelfout**: het model wijkt af van de wettekst. Herstel in het regelwerk.
- **Vraag voor de jurist**: de wettekst laat ruimte, of de tekst en de toelichting lopen uiteen.
- **Volgt de wettekst**: geen actie.

Stand: BW Boek 2 versie 2026-07-01 op de branch, commit `56de87a8fd6`. De modellen zijn in de editor gemaakt en nog niet door een jurist bekeken.

## Samenvatting

- De drie modellen volgen de wettekst op de meeste punten lid voor lid. De grenzen, de termijnen en de uitzonderingen staan erin zoals de wet ze noemt.
- De drie modellen staan los van elkaar. De wet laat de artikelen op elkaar ingrijpen; de modellen doen dat nog niet. Dit is de grootste afwijking (modelfout 1).
- Er zijn vijf vragen voor de jurist. Bij drie daarvan heeft het model nu een lezing ingebouwd die niet is vastgesteld.
- De modellen kunnen in de huidige vorm niet worden uitgevoerd zonder hulpgrepen (modelfout 3 en 7). De scenario's draaien daarom lokaal, op een ingekorte kopie; zie `05-testbaan-scenarios-en-mutatietest`.

## Vragen voor de jurist

### Vraag 1: wanneer wisselt een rechtspersoon van klasse

- **Wettekst (2:395a lid 1).** "op twee opeenvolgende balansdata, zonder onderbreking nadien op twee opeenvolgende balansdata, heeft voldaan aan twee of drie van de volgende vereisten".
- **Wat het model doet.** Wie nog geen micro was, wordt het na twee balansdata achter elkaar waarop is voldaan. Wie al micro was, blijft het tot er twee balansdata achter elkaar niet is voldaan. Na één jaar boven de grenzen blijft de rechtspersoon in het model dus micro.
- **Vraag.** Is dat de juiste lezing van "zonder onderbreking nadien"? En welk regime geldt in het jaar van de eerste overschrijding?
- **Stand.** Het model merkt dit zelf aan als niet te vertalen. Het scenario staat klaar en is geparkeerd tot de lezing vaststaat. Dit is bevinding 2 in `02-pakket-afbakening`.

### Vraag 2: gelden lid 7 en lid 8 van 2:395a alleen voor de micro-rechtspersoon

- **Wettekst.** Lid 1 zegt: "De leden 3 tot en met 6 gelden voor een rechtspersoon die" aan de vereisten voldoet. Lid 7 (fiscale grondslagen) en lid 8 (alleen de beperkte balans openbaar) worden in lid 1 niet genoemd. Art. 2:398 lid 2 noemt wel "Artikel 395a leden 3 tot en met 7".
- **Wat het model doet.** Lid 7 geldt in het model voor elke rechtspersoon, micro of niet. Lid 8 geldt alleen voor de micro-rechtspersoon. De twee leden worden dus verschillend behandeld, terwijl lid 1 ze geen van beide noemt.
- **Vraag.** Gelden lid 7 en lid 8 alleen voor de rechtspersoon die volgens lid 1 micro is?
- **Gevolg voor de check.** Lid 8 bepaalt wat een micro-bv deponeert en valt binnen de afbakening. Lid 7 gaat over waardering en valt erbuiten.

### Vraag 3: de laatste dag van de zes maanden voor het besluit van de algemene vergadering

- **Wettekst (2:398 lid 2).** "uiterlijk zes maanden na het begin van het boekjaar".
- **Wat het model doet.** Het telt zes maanden op bij de eerste dag van het boekjaar. Begint het boekjaar op 1 januari, dan is 1 juli in het model de laatste dag waarop het besluit op tijd is.
- **Vraag.** Is de laatste dag 30 juni of 1 juli?
- **Stand.** De scenario's met 30 juni (op tijd) en 2 juli (te laat) draaien. Het scenario met 1 juli is geparkeerd.

### Vraag 4: welke bedragen gelden voor micro

- **Wettekst (2:395a lid 1, zoals in de corpus).** "niet meer dan € 350.000" en "niet meer dan € 700.000".
- **Besluit van 5 maart 2024 (Stb. 2024, 52), art. 1.** Verhoogt deze bedragen tot € 450.000 en € 900.000.
- **Wat het model doet.** Het rekent met € 350.000 en € 700.000. Het volgt daarmee de tekst die in de corpus staat. Het besluit staat niet in de corpus.
- **Officiële tekst.** De officiële bron (toestand 2026-07-01, opgehaald op 10 december 2026) noemt in het artikel ook € 350.000 en € 700.000, met een redactionele aanvulling: "per 13 maart 2024: € 450.000" en hetzelfde voor € 900.000. De corpus heeft die aanvulling niet.
- **Grondslag.** Art. 2:398 lid 4 geeft de bevoegdheid om de bedragen bij algemene maatregel van bestuur te verhogen. Dat lid noemde art. 2:395a nog niet toen het besluit werd vastgesteld; de nota van toelichting zegt: "Het besluit sorteert voor op deze aanpassing". Art. 2:398 lid 4 noemt art. 2:395a sinds 22 juni 2024 (Stb. 2024, 174). De tekst van art. 2:395a is daarna niet aangepast.
- **Vraag.** Gelden voor micro de bedragen uit de artikeltekst of die uit het besluit, op welke grondslag, en vanaf welk boekjaar?
- **Stand.** Dit is bevinding 1 in `02-pakket-afbakening`. Het scenario met de verhoogde bedragen is geparkeerd.

### Vraag 5: de jaarrekening die te laat is vastgesteld

- **Wettekst (2:394 lid 2).** "Is de jaarrekening niet binnen twee maanden na afloop van de voor het opmaken voorgeschreven termijn overeenkomstig de wettelijke voorschriften vastgesteld, dan maakt het bestuur onverwijld de opgemaakte jaarrekening" openbaar.
- **Wat het model doet.** Is de jaarrekening na die twee maanden alsnog vastgesteld, dan blijft in het model de plicht bestaan om de opgemaakte jaarrekening openbaar te maken. Daarnaast ontstaat de plicht van lid 1 voor de vastgestelde jaarrekening.
- **Vraag.** Blijft de plicht van lid 2 bestaan nadat de jaarrekening alsnog is vastgesteld?
- **Stand.** Het scenario volgt de tekst van lid 2 en draait.

## Modelfouten

Deze punten vragen herstel in het regelwerk. Het herstel gebeurt in de editor; dit document wijzigt de modellen niet.

### Modelfout 1: de artikelen grijpen in de wet op elkaar in, de modellen niet

- **Wettekst.** Art. 2:398 lid 1 laat art. 2:395a in het eerste en tweede boekjaar "ook" gelden voor wie op de eerste balansdatum voldoet. Art. 2:398 lid 3, 6 en 7 sluiten rechtspersonen uit van art. 2:395a. Art. 2:395a lid 8 beperkt wat art. 2:394 vraagt.
- **Wat de modellen doen.** Elk model rekent zijn eigen uitkomst uit. Het model van 2:395a leest de uitkomsten van 2:398 niet, en het model van 2:394 leest de uitkomst van 2:395a lid 8 niet.
- **Gevolg.** Drie situaties krijgen nu een uitkomst die de wet niet geeft:
  - Een nieuwe bv in het eerste boekjaar wordt niet als micro aangemerkt, omdat het model twee balansdata vraagt.
  - Een participatieonderneming die naar de cijfers micro is, wordt als micro aangemerkt.
  - Een micro-bv houdt in het model de plicht om het bestuursverslag openbaar te maken.
- **Stand.** De drie scenario's staan in `samenhang_klasse_en_deponering.feature` en zijn geparkeerd. Bij een proefrun worden ze alle drie rood.
- **Voor de modelleur.** De modellen noemen dit zelf: bij de uitkomsten van 2:398 staat "door geen ander artikel gelezen".

### Modelfout 2: het model van 2:395a vraagt altijd de cijfers van een vorige balansdatum

- **Wettekst.** Een nieuwe rechtspersoon heeft één balansdatum (2:398 lid 1).
- **Wat het model doet.** De cijfers van de vorige balansdatum zijn verplichte invoer. Voor een nieuwe rechtspersoon bestaan ze niet.
- **Gevolg.** Hangt samen met modelfout 1.

### Modelfout 3: vijf uitkomsten kunnen leeg blijven zonder dat het model dat aangeeft

- **Wat er is.** De uiterste datum na vaststelling en de uiterste datum na vernietiging (2:394), en de drie grootheden voor de stichting of vereniging (2:398 lid 5) hebben alleen een waarde als de situatie zich voordoet.
- **Gevolg.** De engine weigert de hele wet bij het laden (typecontrole, code N3). Dit staat los van de grootte van het bestand.
- **Voor de modelleur.** Geef de vijf uitkomsten een `default` of markeer ze als `nullable`.

### Modelfout 4: het model leest uitkomsten die geen andere regeling levert

- **2:394 lid 1.** De wijze van deponeren wordt gelezen uit de Handelsregisterwet 2007. Die wet heeft op de branch geen model. Het model zegt zelf dat de naam een voorstel is.
- **2:394 lid 8.** Vier gegevens worden gelezen uit de Wet op het financieel toezicht. Ook daar is geen model.
- **2:398 lid 6 en 7.** Vier gegevens worden gelezen uit drie Europese richtlijnen. Die staan niet in de corpus.
- **Gevolg.** Deze onderdelen kunnen niet worden uitgevoerd. De scenario's over de beleggingsmaatschappij en de wijze van deponeren zijn daarom geparkeerd. Dit is bevinding 7 in `02-pakket-afbakening`.

### Modelfout 5: een verplicht gegeven dat het model niet gebruikt

- Het model van 2:398 vraagt de balansdatum van het eerste boekjaar als verplichte invoer en doet er niets mee.

### Modelfout 6: één datum voor drie besluiten

- **Wettekst (2:398 lid 2).** De algemene vergadering kan voor art. 2:395a, 2:396 en 2:397 anders besluiten.
- **Wat het model doet.** Het kent één datum van het besluit voor de drie artikelen samen. Besluit de vergadering op verschillende dagen, dan past dat niet.

### Modelfout 7: de onderdelen die niet te vertalen zijn, zijn nog niet aanvaard

- **Wat er is.** Elk van de drie modellen noemt onderdelen van de wettekst die niet in regels te vatten zijn, zoals "onverwijld", "voor zover" en "zonder onderbreking nadien". Dat is zorgvuldig. Geen van die onderdelen is als aanvaard gemarkeerd.
- **Gevolg.** In de standaardmodus weigert de engine dan het hele artikel. De scenario's draaien nu in een modus die doorrekent met het deel dat wel is vertaald.
- **Wie beslist.** Aanvaarden is een besluit van de jurist en het team, per onderdeel.

### Kleine punten

- De uitkomst die lid 3 en lid 7 van 2:398 samenneemt, verwijst als grondslag alleen naar lid 3.
- Het model van 2:394 vraagt een eigen peildatum naast de rekendatum van de engine.

## Wat de wettekst volgt

### BW 2:394

- **Lid 1.** De plicht ontstaat bij vaststelling. De termijn is acht dagen na de vaststelling. De taal: Nederlands, of Frans, Duits of Engels als geen Nederlandse jaarrekening is vervaardigd. De dag van vaststelling moet zijn vermeld.
- **Lid 2.** Twee maanden na de termijn voor het opmaken. "Onverwijld" is aangemerkt als niet te vertalen en wordt niet als datum berekend. De vermelding dat de jaarrekening nog niet is vastgesteld. Twee maanden na gerechtelijke vernietiging.
- **Lid 3.** Twaalf maanden na afloop van het boekjaar.
- **Lid 4.** Bestuursverslag en overige gegevens, met de uitzondering bij terinzagelegging en de tegenuitzondering voor de gegevens onder a en e.
- **Lid 5.** Bij een ontheffing gelden de leden 1 tot en met 4 niet.
- **Lid 6, 7 en 8.** Bewaartermijn van zeven jaar, de belanghebbende, en de drie gevallen waarin een beursvennootschap wordt geacht te hebben voldaan.

### BW 2:395a

- **Lid 1.** De drie vereisten met hun grenzen: "niet meer dan" telt de grens mee, "minder dan 10" niet. Twee of drie vereisten volstaan. De toelichting schrijft "maximaal tien werknemers"; het model volgt de wettekst (bevinding 3 in `02-pakket-afbakening`).
- **Lid 2.** De cijfers van groepsmaatschappijen tellen mee, behalve bij toepassing van art. 2:408.
- **Lid 3 tot en met 6.** Gelden voor de micro-rechtspersoon. Het model stelt vast dat de vrijstelling geldt; wat de vrijstelling inhoudt, staat in de artikelen waarnaar de leden verwijzen.

### BW 2:398

- **Lid 1.** Eerste en tweede boekjaar. Of op de eerste balansdatum is voldaan, wordt aangeleverd.
- **Lid 2.** Een tijdig besluit van de algemene vergadering sluit de vrijstellingen uit. "Voor zover" (een besluit over een deel van de leden) is aangemerkt als niet te vertalen.
- **Lid 3.** Beleggingsmaatschappij of icbe waarvoor art. 2:401 lid 1 geldt.
- **Lid 4.** Niet vertaald; het lid geeft een bevoegdheid en geen regel voor de uitvoering.
- **Lid 5.** Stichting of vereniging als bedoeld in art. 2:360 lid 3.
- **Lid 6 en 7.** De participatieonderneming en de vier groepen organisaties van openbaar belang, waaronder de kredietinstelling die geen instelling is als bedoeld in art. 2 lid 5 van de richtlijn. De aanwijzing bij algemene maatregel van bestuur (onder d) staat open.

## Niet gecontroleerd

- De tekst van art. 2:394, 2:395a en 2:398 is op 10 december 2026 vergeleken met de officiële bron (`06-testbaan-bevindingen-en-rondes`, controles). De andere artikelen niet.
- De toelichting bij leden die na 2015 zijn gewijzigd. Gelezen zijn dossier 34 176 (nr. 3 en nr. 6) en Stb. 2024, 52.
- De artikelen waarnaar wordt verwezen: 2:101, 2:210, 2:360, 2:392, 2:401 en 2:408.
- Art. 2:396 en 2:397; die hebben nog geen model.
