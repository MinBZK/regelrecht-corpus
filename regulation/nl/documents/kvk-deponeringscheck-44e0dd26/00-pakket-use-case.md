# Use case KVK × RegelRecht: bedrijfsklasse- en deponeercheck

Onepager van het team, 1 december 2026, v4 van 3 december 2026. Hier overgenomen als werkdocument; de tabellen uit de onepager staan als lijsten. Dit is de aanleiding voor het traject. De toets aan de wettekst staat in `02-pakket-afbakening.md`.

## Samenvatting

We stellen KVK voor om samen een bedrijfsklasse- en deponeercheck voor rechtspersonen live te zetten: de ondernemer ziet in MijnOverheid Zakelijk in welke bedrijfsklasse de onderneming valt, wat er gedeponeerd moet worden en tot wanneer. De regel uit Boek 2 BW (titel 9) wordt gecodeerd en uitgevoerd in RegelRecht; KVK levert de cijfers van eerdere jaren en verstuurt de herinnering via de berichtenbox.

We kiezen deze casus omdat de rekenregel klein is, KVK een deel van de gegevens al heeft en de keten kort is. Zo kunnen we RegelRecht in de hele keten toetsen en komt er eerder iets bij echte ondernemers.

Wat we KVK vragen: een verkennend gesprek over haalbaarheid, toegang tot de gedeponeerde XBRL-gegevens voor het vooraf invullen, en een contactpersoon voor de juridische en inhoudelijke toets van de gecodeerde regel.

## Probleem voor de ondernemer

Bv's en nv's moeten jaarlijks een jaarrekening deponeren, maar wat er in moet hangt af van de bedrijfsklasse, en die bepalen is lastiger dan het lijkt.

- **De regel is niet intuïtief.** De klasse hangt af van twee van drie criteria, twee jaar achter elkaar. Wie in één jaar groeit, verandert niet meteen van klasse.
- **"Micro" betekent niet overal hetzelfde.** De Europese mkb-definitie die RVO hanteert (micro: minder dan 10 werknemers en maximaal € 2 miljoen omzet of balanstotaal) wijkt sterk af van de grenzen in het BW (€ 450.000 balanstotaal, € 900.000 omzet). Ondernemers halen ze door elkaar.
- **Ondernemers rapporteren mogelijk in een te hoge klasse.** Een analyse op [Accountant.nl](https://www.accountant.nl/vaktechniek/2026/2/het-raadsel-van-de-270.000-verdwenen-micro-ondernemingen) noemt als een van de mogelijke verklaringen voor een daling van het aantal micro-deponeringen dat ondernemingen als klein deponeren terwijl ze micro zijn, omdat ze de categorie micro niet kennen. Dat is meer werk en meer openbaarheid dan nodig.
- **De termijn is kort.** Na vaststelling moet de jaarrekening [binnen acht dagen na vaststelling](https://www.kvk.nl/deponeren/uiterste-termijn-deponeren-jaarrekening/) bij KVK liggen, en uiterlijk twaalf maanden na afloop van het boekjaar. Wie die uiterste termijn overschrijdt, begaat een economisch delict.

De ondernemer, of de boekhouder die het namens de onderneming doet, zoekt dit nu zelf uit op kvk.nl of laat het over aan de accountant. Wie een accountant of boekhoudpakket gebruikt, kan de klasse daar al krijgen. De check is daarom vooral bedoeld voor bv's en nv's die hun jaarrekening zelf opstellen en deponeren. Hoe groot die groep is, is een vraag aan KVK.

## De use case

De ondernemer krijgt in MijnOverheid Zakelijk een uitlegbare uitkomst: "u bent micro, u deponeert een beperkte balans, binnen acht dagen na vaststelling en uiterlijk twaalf maanden na afloop van het boekjaar". Daarbij staat ook waarom.

1. De ondernemer logt in op MijnOverheid Zakelijk namens de bv.
2. De ondernemer geeft aan of de bv deel uitmaakt van een groep. Zo ja, dan verwijst de check door: groepen vallen buiten de eerste versie, omdat de cijfers van de groep meetellen.
3. Het balanstotaal van het vorige boekjaar staat al klaar, uit de jaarrekening die bij KVK is gedeponeerd, en mogelijk ook de klasse waarin toen is gedeponeerd. Micro's en kleine bv's deponeren geen omzet; welke cijfers verder beschikbaar zijn, is een vraag aan KVK.
4. De ondernemer vult balanstotaal, netto-omzet en het gemiddelde aantal werknemers in: voor het nieuwe boekjaar, en voor het vorige boekjaar voor zover KVK die cijfers niet heeft. De klasse hangt af van twee opeenvolgende jaren en van de klasse van het jaar daarvoor.
5. RegelRecht bepaalt de bedrijfsklasse en wat er gedeponeerd moet worden.
6. De ondernemer ziet de uitkomst met uitleg per criterium en een link naar het deponeerportaal van KVK.
7. Rond de deponeertermijn stuurt KVK een herinnering via de berichtenbox, met een notificatie, zodra notificatiedienst en berichtenbox dat ondersteunen.

**Invoer**

- Gegevens: balanstotaal, netto-omzet, gemiddeld aantal werknemers (twee boekjaren), klasse vorig jaar.
- Bron: vorig jaar KVK (XBRL, vooral het balanstotaal); dit jaar de ondernemer.
- Status: informatief, geen beschikking.

**Uitkomst**

- Bedrijfsklasse: micro, klein, middelgroot of groot.
- Welke stukken openbaar gemaakt moeten worden.
- Termijn en herinnering.

**Buiten scope voor de eerste versie:** groepen en geconsolideerde jaarrekeningen, de groepsvrijstelling (art. 2:403 BW), beursgenoteerde ondernemingen, banken en verzekeraars, de controleplicht, CSRD en het daadwerkelijk deponeren zelf.

**Status van de uitkomst.** De deponeerplicht staat in het privaatrecht (Boek 2 BW). Er is geen bestuursorgaan dat een lezing van deze regel vaststelt, dus de gecodeerde regel krijgt geen rechtskracht. De uitkomst is een hulpmiddel: het bestuur van de bv blijft verantwoordelijk voor een juiste jaarrekening en voor tijdig deponeren. Dat staat ook bij de uitkomst.

## De regel

Een rechtspersoon valt in een klasse als hij op twee opeenvolgende balansdata aan minstens twee van de drie criteria voldoet, en verlaat die klasse pas als dat twee opeenvolgende jaren niet meer zo is (art. 2:395a tot en met 2:398 BW). In het eerste boekjaar telt de eerste balansdatum (art. 2:398 lid 1). Groepscijfers tellen mee. De grenzen gelden sinds de indexatie voor boekjaren vanaf 2024 ([Stb. 2024, 52](https://zoek.officielebekendmakingen.nl/stb-2024-52.html); zie ook [KVK](https://www.kvk.nl/deponeren/waaruit-bestaat-de-jaarrekening/)).

- **Micro:** balanstotaal t/m € 450.000, netto-omzet t/m € 900.000, gemiddeld minder dan 10 werknemers.
- **Klein:** balanstotaal t/m € 7,5 mln, netto-omzet t/m € 15 mln, gemiddeld minder dan 50 werknemers.
- **Middelgroot:** balanstotaal t/m € 25 mln, netto-omzet t/m € 50 mln, gemiddeld minder dan 250 werknemers.
- **Groot:** balanstotaal meer dan € 25 mln, netto-omzet meer dan € 50 mln, gemiddeld 250 of meer werknemers.

Wat er openbaar moet: bij micro een beperkte balans, bij klein een verkorte balans met toelichting, bij middelgroot en groot meer onderdelen, waaronder het bestuursverslag. De jaarrekening moet binnen acht dagen na vaststelling bij KVK worden gedeponeerd, en uiterlijk twaalf maanden na afloop van het boekjaar (art. 2:394 lid 3 BW).

De rekenregel is klein: drie criteria, vaste grenzen, een telling van "twee van drie" en de klasse van het vorige jaar. Er is geen ruimte voor afweging. Wel vragen enkele begrippen uitleg: wat telt als netto-omzet, hoe het gemiddelde aantal werknemers wordt bepaald, hoe het eerste boekjaar telt en wanneer een bv tot een groep behoort. Die lezing laten we toetsen. Dat maakt de regel geschikt om in RegelRecht te coderen en te laten toetsen.

## De keten

Eén uitvoerder, één regel: de keten van de deponeercheck blijft kort.

- **Ondernemer (bv, nv):** vult de cijfers in; ziet klasse en termijn.
- **MijnOverheid Zakelijk:** toont check en uitkomst; berichtenbox en notificatie.
- **RegelRecht:** voert de gecodeerde regel uit; geeft uitleg per criterium.
- **KVK:** levert cijfers vorig jaar; stuurt herinnering termijn.
- **Regeleigenaar:** Boek 2 BW, titel 9; toetst de lezing.

MijnOverheid Zakelijk is de enige plek waar de ondernemer komt. RegelRecht rekent, KVK levert de gegevens en stuurt de herinnering, en de regeleigenaar toetst de lezing. Er is geen tweede uitvoerder en geen nieuwe koppeling met persoonsgegevens nodig.

## Waarom deze casus

Deze use case staat naast de use case "inschrijving nieuwe vestiging", waar KVK nu aan werkt en waarvoor in de RegelRecht-PoC al een KVK-cel bestaat. Bij KVK kunnen we die twee samen oppakken. Vergeleken met "iemand aannemen met afstand tot de arbeidsmarkt", met zeven regelingen bij drie loketten, gaat het hier om één uitvoerder en één regel, en kan de casus sneller door de hele keten heen.

- **Eenvoud van de regel:** drie criteria over twee jaar, vaste grenzen, geen afweging.
- **Aantal partijen:** één uitvoerder (KVK), één regeleigenaar.
- **Gegevens:** deels al bij KVK (balanstotaal vorig jaar); geen nieuwe koppeling met persoonsgegevens.
- **Juridisch gewicht:** informatieve uitkomst, geen beschikking, geen bezwaar en beroep.
- **Bereik:** alle bv's en nv's; over 2024 werden ruim 950.000 jaarrekeningen in XBRL bij KVK geregistreerd (Accountant.nl).
- **Aansluiting MOZa:** KVK overweegt een eigen proefopstelling voor het Federatief Berichtenstelsel; het innovatieteam van KVK wil met RegelRecht aan de slag.

### Wat we van RegelRecht toetsen

- Kan een regel uit een formele wet (BW) gecodeerd, getoetst en bij echte ondernemers uitgevoerd worden?
- Hoe gaat RegelRecht om met begrippen die uitleg vragen, zoals netto-omzet en gemiddeld aantal werknemers, en laat de uitleg zien welke lezing is gekozen?
- Is de uitkomst uitlegbaar: per criterium zichtbaar waarom iemand in een klasse valt?
- Gaat de motor goed om met tijd: twee boekjaren vergelijken, een klasse die pas na twee jaar wisselt, en grenzen die bij indexatie veranderen (laatst per 2024)?
- Kunnen verschillende definities van hetzelfde begrip (micro in het BW tegenover micro in de Europese mkb-definitie) naast elkaar bestaan en uitgelegd worden?

## Open vragen voor KVK

- Heeft KVK zelf al een klassecheck of beslisboom? Dat bepaalt of deze check iets toevoegt, of dat we die kunnen hergebruiken of vervangen.
- Hoeveel bv's en nv's stellen hun jaarrekening zelf op en deponeren zelf, zonder accountant of boekhoudpakket?
- Is er een voornemen om balansgegevens van micro's via de Belastingdienst naar KVK te laten gaan? Wij vonden geen wetsvoorstel. Als het er komt, richten we ons dan op kleine en middelgrote bv's?
- Mogen we de gedeponeerde XBRL-gegevens van vorig jaar gebruiken om de check vooraf in te vullen, welke velden bevatten die per klasse, staat erin in welke klasse is gedeponeerd, en via welke koppeling?
- Wie bij KVK beoordeelt of de gecodeerde regel klopt, en wie is de juridische regeleigenaar (waarschijnlijk JenV voor Boek 2 BW)?
- Kan KVK de herinnering over de deponeertermijn via de FBS-route in de berichtenbox zetten?
- Welke gegevens heeft KVK over hoe vaak ondernemers in de verkeerde klasse of te laat deponeren? Dat wordt onze nulmeting.

## Voorstel vervolgstappen

1. **Verkennend gesprek met KVK (december):** deze one-pager bespreken en de open vragen beantwoorden.
2. **Regel coderen in RegelRecht:** de groottecriteria uit Boek 2 BW in het corpus zetten, met testgevallen rond de grenzen. Het demo-corpus van RegelRecht heeft al een model voor de deponeertermijn (art. 2:394 BW).
3. **Toets door de regeleigenaar:** KVK en de juridische eigenaar toetsen de lezing van de regel en de uitleg.
4. **Klikbaar prototype in MijnOverheid Zakelijk:** testen met vijf tot acht ondernemers en boekhouders.
5. **Pilot in de hele keten (voorjaar 2027, periode af te stemmen met KVK):** check en uitkomst met een kleine groep bv's, in de periode waarin bv's hun jaarrekening over 2026 opmaken. Die moet binnen vijf maanden na afloop van het boekjaar zijn opgemaakt, met uitstel uiterlijk binnen tien maanden; in januari tot maart hebben veel bv's hun cijfers nog niet rond. De herinnering via de berichtenbox hangt af van de planning van notificatiedienst en berichtenbox.

Na de pilot meten we de tijd die een ondernemer kwijt is aan het bepalen van de klasse, het aantal deponeringen in de juiste klasse en het aantal op tijd gedeponeerde jaarrekeningen.

## Bronnen

- [KVK – Waaruit bestaat de jaarrekening?](https://www.kvk.nl/deponeren/waaruit-bestaat-de-jaarrekening/)
- [KVK – Uiterste datum deponeren](https://www.kvk.nl/deponeren/uiterste-termijn-deponeren-jaarrekening/)
- [Staatsblad 2024, 52](https://zoek.officielebekendmakingen.nl/stb-2024-52.html)
- [Accountant.nl](https://www.accountant.nl/vaktechniek/2026/2/het-raadsel-van-de-270.000-verdwenen-micro-ondernemingen)
- [RVO – mkb-definitie](https://www.rvo.nl/node/1284)
