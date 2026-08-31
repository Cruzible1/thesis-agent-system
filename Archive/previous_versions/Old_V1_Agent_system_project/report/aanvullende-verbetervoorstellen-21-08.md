# Aanvullende verbetervoorstellen — V28 t/m V33 (21-08-2026)

**Update 21-08, na beoordeling door Fuad:** V28, V30, V31 en V32 zijn goedgekeurd en staan nu live in Notion (Advies & Verbetervoorstellen) — links per voorstel hieronder. V33 is volledig ingetrokken (geen TC-aangrijpingspunt: TC heeft geen direct klantcontact, CS is de enige tussenschakel). V29 is behouden maar expliciet gemarkeerd als **buiten de onderzoeksscope** en daarom niet aan Notion toegevoegd. Zie decisions.md DECISION-004 voor de volledige onderbouwing. De rest van dit document staat qua inhoud ongewijzigd (werkdocument van vóór de beoordeling), met bovenstaande uitkomst per voorstel erin aangetekend.

## Waar deze vandaan komen

Dit zijn geen nieuwe bevindingen, maar zes voorstellen die zijn afgeleid uit wat er ná 19-08 is bijgekomen: de CS-sessie, het Planning-interview met Sander, de chauffeursronde van 20-08, en de Zandbak. Die informatie stond er op 19-08 nog niet, dus deze voorstellen konden toen niet in de set zitten. Ze zijn opgesteld volgens exact dezelfde regel als de eerste 27: herleidbaar naar een bestaande bevinding, niets bijverzonnen, en waar de oorzaak niet vaststaat blijft Haalbaarheid leeg met precies één vraag ernaast.

Met deze zes komt de set op **33 voorstellen** (27 + 6). Vier zijn nog niet door jou bevestigd (V28, V29, V30, V33 steunen op één bron, meestal de CS-sessie) — dat staat er expliciet bij, net als bij V2 en V13 in de vorige set.

---

## Overzicht van de aanvulling

| # | Voorstel | Cluster | Impact | Haalb. | Status (21-08) |
|---|---|---|---|---|---|
| V28 | Goedkeuringsstap vóór ritafsluiting bij deviation | Registratie & opvolging | H | — | ✅ In Notion |
| V29 | Onafhankelijke steekproef op de nalevering-KPI (98%) | Samenwerking TC ↔ CS | M | — | ⛔ Buiten scope — niet in Notion |
| V30 | TC/CS-meldingtemplate herinvoeren | Samenwerking TC ↔ CS | M | **H** | ✅ In Notion |
| V31 | BC-bericht ontkoppelen van navigatie-/losscherm | Boardcomputer & LogiBase | M | — | ✅ In Notion |
| V32 | Opstartcommunicatie DisK terug op het afgesproken kanaal | Planning ↔ uitvoering | M | **H** | ✅ In Notion |
| V33 | ~~Overmacht-/coulancecriteria vastleggen en delen met TC~~ | Samenwerking TC ↔ CS | M | **H** | ❌ Ingetrokken — geen TC-aangrijpingspunt |

Drie van de zes (V30, V32, V33) zijn nu al volledig scoorbaar (M/H) en kunnen net als de zes uit de vorige set direct door naar `Uitgewerkt`. De andere drie wachten op precies één antwoord, hieronder steeds genoemd.

---

## V28 · Goedkeuringsstap vóór ritafsluiting bij deviation

**Wat:** een chauffeur kan een rit alleen afsluiten met toestemming van TC, specifiek bij een deviation. Bij afwijking krijgt TC een melding, vraagt na bij de chauffeur, belt zo nodig de klant, en pas dan mag de chauffeur doorrijden naar de volgende rit.

**Onderbouwing:** CS opperde dit zelf tijdens de CS-sessie (19/20-08): *"Chauffeur moet die order echt alleen kunnen afsluiten met toestemming van TC. [...] Er moet gewoon niet om die boardcomputer heen gegaan kunnen."* Dit raakt rechtstreeks het best onderbouwde probleem in het dossier — de niet-afgemelde laatste stop (V7): één vergeten handeling geeft twee datagaten en vervuilt de CS-afvalbak.

**Waarom dit een eigen voorstel is en niet gewoon V7-stap-2:** V7 stap 2 is *signalering achteraf* (een melding zodra een rit te lang openstaat). Dit is een *voorwaarde vooraf* (niet kunnen doorrijden zonder akkoord) — een steviger, preventief mechanisme in plaats van detectie. Beide kunnen naast elkaar bestaan; dit is een verdergaande variant, niet een vervanging.

**Impact H** — raakt dezelfde keten als V7 (Data Control, CS-afvalbak, KPI's), en preventief in plaats van pas achteraf gecorrigeerd.
**Haalbaarheid: nog niet te scoren.**

**Blokkerende vraag:** kan Transpas/de boardcomputer technisch een rit blokkeren tot TC-akkoord? Dat is dezelfde vraag als bij V19/A2 — wat de interne Transpas-beheerder kan aanpassen.

**Update 21-08: goedgekeurd door Fuad en toegevoegd aan Notion** (Advies & Verbetervoorstellen) — [pagina](https://app.notion.com/p/3c3c76cb2690811ab46ded5a2a5babfe?pvs=204). Blijft technisch geblokkeerd op de A2-vraag hierboven.

---

## V29 · Onafhankelijke steekproef op de nalevering-KPI (98%)

**Wat:** periodiek een steekproef trekken op de naleveringscijfers die CS zelf registreert en die als 98%-streefgetal naar klanten gaan, en die toetsen tegen een andere bron (bv. Transpas-ritstatus).

**Onderbouwing:** CS_VRAGEN (19/20-08): CS registreert bij elke nalevering zelf de reden, categorie en status, en dat cijfer wordt ook naar klanten gebruikt — *"is het voor CS beter tegenover klanten als dit getal zo hoog mogelijk is [...] dit zorgt voor een belangenverstrengeling."* Dezelfde partij die het probleem (mede) veroorzaakt of afhandelt, houdt ook de eigen verantwoordingscijfers bij.

**Waarom dit voorstel zo is ingericht:** *hóe* CS de eigen registratie intern doet valt buiten scope (dat is CS's eigen proces). Wat er binnen scope valt is de betrouwbaarheid van een cijfer waar TC/management op leunt — vandaar een toetsing naast het proces, niet een herontwerp ervan.

**Impact M** — raakt de betrouwbaarheid van een KPI richting management/klant, niet de dagelijkse levering zelf.
**Haalbaarheid: nog niet te scoren.**

**Blokkerende vraag:** heeft Transpas de ritdata al beschikbaar om een steekproef tegen af te zetten, en wie zou die trekken (TC zelf, of een derde)? Hangt samen met V19/V20 (Transpas-datakwaliteit).

**Update 21-08: behouden, maar expliciet buiten de onderzoeksscope.** Fuad heeft bevestigd dat TC geen direct klantcontact heeft en CS altijd de tussenschakel is — het gaat hier om CS's eigen registratieproces, dat op zichzelf buiten TC's onderzoeksscope valt. Dit voorstel is daarom **niet** aan Notion (Advies & Verbetervoorstellen) toegevoegd, maar blijft in dit dossier staan als constatering: het raakt de betrouwbaarheid van een KPI-cijfer (98%) waar TC/management wel op leunt voor eigen rapportage. Zie decisions.md DECISION-004.

---

## V30 · TC/CS-meldingtemplate herinvoeren

**Wat:** het sjabloon dat vroeger tussen TC en CS werd gebruikt voor meldingen terugvinden en opnieuw invoeren, of — als het niet meer te achterhalen is — een vergelijkbaar kort, vast format afspreken.

**Onderbouwing:** Planning-interview met Sander (20-08): er bestond vroeger een meldingtemplate tussen TC en CS dat de communicatie versnelde; dat is nu weg, en de communicatie wordt nu beschreven als een *"ping-pong verhaal."*

**Waarom dit los staat van V1:** V1 legt de rolverdeling en kanaalkeuze vast (wie doet wat, via welk kanaal). Dit gaat over het bericht-format zelf zodra je toch al via dat kanaal communiceert — een kleinere, aanvullende ingreep die V1 versterkt in plaats van overlapt.

**Impact M** — raakt de dagelijkse werkdruk/communicatiesnelheid tussen TC en CS, niet direct de levering.
**Haalbaarheid H** — het bestond al eerder, dus dit is hervatten, geen nieuw systeem of budget.

**Update 21-08: goedgekeurd door Fuad en toegevoegd aan Notion** (Advies & Verbetervoorstellen, page id `3c3c76cb-2690-812f-a5e1-d4c27f9c7be4`). Het oude sjabloon zelf is nog niet teruggevonden.

---

## V31 · BC-bericht ontkoppelen van navigatie-/losscherm

**Wat:** laten onderzoeken of een LogiBase-bericht op de achtergrond kan verschijnen in plaats van het navigatie- of losscherm te blokkeren totdat de chauffeur heeft gereageerd.

**Onderbouwing:** nieuwe bevinding uit de chauffeursronde (20-08): een LogiBase-bericht onderbreekt het navigatie- of losscherm tot het is beantwoord — een mogelijke verklaring waarom chauffeurs WhatsApp verkiezen boven het bedoelde hoofdkanaal.

**Waarom dit meetelt:** dit is een concreet, technisch aangrijpingspunt voor iets dat tot nu toe vooral als adoptie/gedrag werd gelezen (vgl. de Charterlink-discussie bij V15) — als dit blokkerende gedrag verholpen wordt, kan dat een deel van de WhatsApp-uitwijking wegnemen zonder dat er iets aan gedrag of training hoeft te veranderen.

**Impact M** — raakt de adoptie van het beoogde communicatiekanaal met eigen chauffeurs.
**Haalbaarheid: nog niet te scoren.**

**Blokkerende vraag:** zelfde infrastructuurvraag als V17 — wie beheert de BC-software en kan dit gedrag aangepast worden? Wacht op TASK-002/A1 (Yuri).

**Let op:** nog niet gevalideerd op meerdere locaties — een andere nieuwe bevinding uit dezelfde ronde (Apeldoorn-DisK gebruikt LogiBase vrijwel volledig) suggereert dat dit mogelijk per locatie verschilt.

**Update 21-08: goedgekeurd door Fuad en toegevoegd aan Notion** (Advies & Verbetervoorstellen, page id `3c3c76cb-2690-8110-9cd2-fdf41666ed10`). Blijft geblokkeerd op de A1/Yuri-vraag.

---

## V32 · Opstartcommunicatie DisK terug op het afgesproken kanaal

**Wat:** uitzoeken waarom de starttijd-communicatie bij DisK is afgeweken van het vastgelegde proces, en het terugbrengen naar het afgesproken kanaal — of, als de nieuwe werkwijze inmiddels de praktijk is en goed werkt, het proces bewust bijwerken in plaats van het stilzwijgend te laten afwijken.

**Onderbouwing:** nieuwe bevinding uit de chauffeursronde (20-08): de starttijd-communicatie is verschoven van WhatsApp naar een late e-mail rond 01:00–02:00 uur — dat wijkt af van het gedocumenteerde proces ("planning appt de starttijd").

**Impact M** — een gemiste of te laat gelezen nachtelijke e-mail raakt direct de opstart van de volgende dag.
**Haalbaarheid H** — is uit te zoeken en te borgen binnen TC/Planning zelf, geen systeemwijziging.

**Update 21-08: goedgekeurd door Fuad en toegevoegd aan Notion** (Advies & Verbetervoorstellen, page id `3c3c76cb-2690-81b6-b9ba-e69644154427`). Thema-cluster stond in Notion bewust nog open (twijfel tussen Planning ↔ uitvoering en Bezetting, kennis & continuïteit) — hier onder Planning ↔ uitvoering geplaatst omdat het direct over de dagelijkse overdracht gaat, maar dat was onze keuze, geen vaststaand feit.

---

## V33 · [Ingetrokken] Overmacht-/coulancecriteria vastleggen en delen met TC

**Status 21-08: volledig ingetrokken, niet alleen herschreven.** Oorspronkelijke tekst hieronder ter referentie, doorgestreept qua strekking.

~~**Wat:** de criteria die CS informeel al hanteert bij overmacht en klantfouten kort en eenduidig vastleggen, en delen met TC, zodat niet steeds per geval nagevraagd moet worden.~~

**Waarom ingetrokken:** het voorstel legde de verantwoordelijkheid voor het bepalen van hoe en wat bij overmacht/coulance bij CS, maar formuleerde het als een TC-taak ("delen met TC", "vastleggen"). Fuad heeft bevestigd dat TC geen direct klantcontact heeft — CS is altijd de enige tussenschakel richting de klant. Anders dan bij V12 (waar de classificatie een TC-routeringsbeslissing rechtstreeks raakt) is er hier geen enkele TC-operationele beslissing die van deze criteria afhangt. Een eerste reframing (CS krijgt een "aanspreekpunt bij CS" i.p.v. eigenaarschap bij TC) werd overwogen, maar viel om dezelfde reden alsnog weg: zonder TC-aangrijpingspunt is er geen TC-voorstel, alleen CS-context.

**Onderbouwing (oorspronkelijk, blijft staan als bevinding, niet als voorstel):** CS_VRAGEN (19/20-08): bij overmacht (sneeuw e.d.) bestaat geen vaste regel — CS legt het eerst bij de klant, anders 50/50; bij klantfouten (te laat, crossdock-fout) is het altijd voor rekening van ID/free delivery. Deze criteria bestaan dus al informeel bij CS. Dit blijft in het dossier staan als constatering/mededeling over hoe CS dit intern regelt, niet als TC-knelpunt — nog niet als zodanig geherlabeld in Notion (zie tasks.md TASK-006b).

Zie decisions.md DECISION-004 voor de volledige rationale.

---

## Wat dit niet doet

Twee dingen bewust NIET als nieuw voorstel behandeld, om de set niet kunstmatig op te blazen:

- **Pompwagens (V25).** Bjorn's nieuwere antwoord (20-08: genoeg pompwagens, ca. 20; het echte probleem is zoekraken/meenemen) spreekt Menno's oudere aanname (tekort) tegen — dit verandert mogelijk de aard van V25 van "bijkopen" naar "beheer/tracking van bestaande pompwagens en sleutels", maar dat is een **herziening van V25**, geen nieuw voorstel. Staat als openstaande tegenspraak in tasks.md (TASK-005) — pas na die keuze aanpassen.
- **Klantspecifieke afspraken (V12).** De CS-sessie heeft V12 een deel van zijn antwoord gegeven (Excel per klant, prijs/facturatie) — dat is verwerkt als update van V12's onderbouwing, niet als nieuw voorstel.

## Voor de meeting met Armand (bijgewerkt 21-08, na beoordeling)

Actuele stand: V28, V30, V31 en V32 staan live in Notion (Advies & Verbetervoorstellen — nu 8 voorstellen totaal, was 4). Van deze aanvulling is dus alleen **V30 en V32** volledig gescoord (M/H) en direct te presenteren als "klaar voor `Uitgewerkt`"; V28 en V31 zijn goedgekeurd maar wachten nog op precies één technische vraag (A1/A2) voordat Haalbaarheid gescoord kan worden — dat kun je net als bij de vorige set eerlijk presenteren als "concept, wacht op één antwoord." V33 is vervallen (geen TC-voorstel meer) en V29 is bewust buiten de presentatie-set gehouden (buiten onderzoeksscope) — beide dus niet meenemen in het Armand-overzicht als voorstel, hoogstens als constatering indien relevant.
