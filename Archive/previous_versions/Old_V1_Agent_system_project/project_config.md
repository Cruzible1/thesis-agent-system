# Project Configuration

project_id: truckcontrol-idl
project_name: Truckcontrol (DisK & FTL) — ID Logistics
project_type: Procesanalyse & verbetervoorstellen (intern onderzoek)
version: 1.1
status: active

## Objective

Letterlijke probleemstelling en doelstelling, vastgesteld met John en Armand — **niet vrij te herformuleren** (Notion: "🤝 Probleem en Doelstellingen", `392c76cb2690807c9392e3fd1d4e7a56`).

**Probleemstelling:** "Binnen Truckcontrol (DisK en FTL) is er op dit moment geen volledig, gevalideerd overzicht van de dagelijkse werkwijze, de knelpunten die daarin spelen en de openstaande vragen die daarover leven. Daardoor is het voor management lastig om een onderbouwd beeld te krijgen van waar en hoe de afdeling verbeterd zou kunnen worden."

**Doelstelling:** "Een volledig en geverifieerd overzicht opleveren van de huidige werkwijze, knelpunten en open vragen binnen Truckcontrol (DisK en FTL), zodat management op basis van feitelijke, onderbouwde informatie geïnformeerd wordt over de potentiële verbeteringen en automatisering bij Truckcontrol." Concreet:
- Alle operationele knelpunten en open vragen per afdeling (DisK/FTL) inventariseren en valideren met de betrokken medewerkers.
- De bestaande processen binnen Truckcontrol in kaart brengen.
- Op basis hiervan gericht advies **kunnen** geven over waar verbetering het meeste effect heeft.

Procesverbetering en automatisering zijn geen twee sporen: automatisering is één van de vormen die een verbetervoorstel kan aannemen, naast werkafspraak, systeeminstelling, inkoop of documentatie. Volgorde: eerst procesanalyse, dan probleemanalyse (onderbouwd met observaties/frequentie/tijd), dan advies — met automatisering genoemd waar het proces er klaar voor is.

## Background

- Opdrachtgever: John (eindverantwoordelijke TC, proceseigenaar Data Control). Tweede persoon bij wie opzet/doelstelling wordt afgetikt: Armand.
- Onderzoekers: Fuad en Jesse.
- TC bestaat uit DisK (distributie klein, bakwagens) en FTL (full trailer load, trekker + trailer); stuurt de dagelijkse ritvoering aan tussen planning en chauffeurs/charters.
- Onderzoek loopt sinds begin juli 2026. Dossier bijgehouden in Notion ("Truckcontrol - ID Logistics").

## Success Criteria

Een verbetervoorstel is `Klaar voor management` zodra het:
1. gekoppeld is aan een probleemcluster;
2. gekoppeld is aan minstens één onderbouwende bevinding;
3. zowel Impact als Haalbaarheid heeft (beide L/M/H).

Statusverloop per voorstel: `Concept` → `Uitgewerkt` → `Klaar voor management` → `Besproken`.

## Deliverables

- Een set verbetervoorstellen voor management, elk herleidbaar naar bevinding(en) + probleemcluster + score.
- Eventueel een presentatie (precedent: zie sources.md, SOURCE-003).

## Scope

### In Scope
- Dagelijkse werkwijze, knelpunten en open vragen van TC (DisK + FTL).
- Andere afdelingen/systemen, maar uitsluitend het raakvlak met TC's werk — niet hun interne werking. Uitzondering: bij Optiflow is alleen het overdrachtsmoment scope.
- Bij klantspecifieke afspraken: WAAR ze worden vastgelegd, WIE ervan weet, WELKE partijen betrokken zijn (registratie-/kennisvraag). Niet: HOE de afspraak per klant wordt uitgevoerd (uitvoeringsdetail).
- Onboarding van TC-medewerkers zelf (niet die van chauffeurs — dat is Joyce's traject).
- Data Control als dagelijkse TC-taak (niet de KPI-rapportagecyclus erboven).

### Out of Scope
- KPI-rapportagecyclus (managementinformatievraagstuk).
- Interne werking van Optiflow bij Planning.
- Onboardingproces van chauffeurs (Joyce's traject).
- Verlofgoedkeuringsroute (HR-workflow).
- Hoe een klantspecifieke afspraak per klant wordt uitgevoerd (wel: de registratie ervan, zie In Scope).
- Verdere detaillering van de M&O-lijst bij crossdock (proces is voldoende in kaart).

### Alleen als context — signaleren, niet uitzoeken
- Garagetraject en ontbrekend escalatieproces bij vertraging (Fleet).
- Ideale FTE voor DisK — dit is een management/HR-besluit, praktisch gehouden op 3 (zie decisions.md DECISION-003); het project signaleert dit, het onderzoekt de onderbouwing niet verder op eigen initiatief.
- Sentiment over Oost-Europese chauffeurs (geen onderbouwing, geen bevinding — zie Evidence Rules).

### Lijkt buiten scope, maar is het niet
- Chauffeursvragen over LogiBase/WhatsApp — dit is de tegenmeting onder het cluster Boardcomputer & LogiBase, geen aparte chauffeurskwestie.
- CS-vraag over CMR-generatie — alleen het raakvlak met TC is scope, niet CS' interne verwerking.
- Waarom onduidelijkheden over retouraantallen ontstaan — dit is een registratievraag, geen klantendossier.

## Constraints

- Zelfopgelegde einddeadline: 24-08-2026 ("rapport zo goed als af"). Er ligt een tussentijds ijkpunt vóór die datum waarop de voorstellenset presentabel moet zijn, niet af — exacte datum/tijd: zie state.md (wijzigt per week, hoort niet in dit bestand).
- Scoring is strikt: een voorstel waarvan de oorzaak nog niet vaststaat krijgt geen Haalbaarheid en blijft `Concept`.
- Dieptetoets voor vragen: een vraag hoort erin als het antwoord het advies verandert; anders trivia (prio L) of kan weg.
- Eén laag doorvragen naar oorzaak en eigenaar — hoort erbij, maar niet oneindig diep.
- Drie prioriteitsschalen blijven gescheiden: Vragen (dieptetoets), Bevindingen (frequentie × TC-tijd per voorval), Voorstellen (Impact × Haalbaarheid). Een criterium van het ene spoor niet op het andere toepassen.
- Sentiment is een vindmiddel, geen bevinding — moet met frequentie/tijd onderbouwd worden.
- Notion-schrijfacties eerst voorleggen, tenzij expliciet gevraagd.
- Praktische tool-beperking: de Notion SQL-quota van de workspace is beperkt en raakt regelmatig op — bij twijfel individuele pagina's/fetches gebruiken in plaats van database-brede queries. Pagina's kunnen niet via de MCP-tools verwijderd worden; markeren en handmatig laten verwijderen.

## Evaluation Criteria

**Voorstellen** — Impact × Haalbaarheid (L/M/H):

| | L | M | H |
|---|---|---|---|
| Impact | Scheelt tijd, raakt levering/klant niet | Raakt dagelijkse werkdruk/datakwaliteit merkbaar | Raakt levering, klant of continuïteit van de afdeling |
| Haalbaarheid | Vraagt leverancier, budget of extern traject | Kan intern, maar vraagt afstemming/IT-capaciteit | Kan TC zelf, binnen huidige middelen |

Scoreregel: impact scoren op het zwaartepunt van het cluster, niet op hoe irritant één losse bevinding is.

Impact × Haalbaarheid is de **uitkomst** van een voorstel-analyse, niet de analyse zelf. Vóór het scoren hoort minstens dit langs te zijn gekomen:
- Botst het met de huidige werkwijze?
- Waarom werkt men nu zoals men werkt? (kan een goede reden zijn om niet te veranderen)
- Wat zijn de goede én de slechte consequenties, inclusief neveneffecten?
- Staat de oorzaak vast? Zo niet: geen Haalbaarheid, blijft `Concept`.
- De vijf roadblocks: datakwaliteit bij de bron, adoptie, technische betrouwbaarheid, registratie en eigenaarschap, wijzigingsbevoegdheid in het systeem.

Voorgesteld selectiecriterium voor automatisering (één bron, Zandbak-notitie — nog niet door Fuad bevestigd als vaste regel): **automatiseer de overdracht tussen partijen, niet de handeling van de medewerker zelf.**

**Bevindingen** — prioriteit = frequentie × TC-tijd per voorval (expliciet niet chauffeurswachttijd; volledige toepassing in `claude/2026-08-12-prioritering-onbekende-bevindingen.md`, zie sources.md). Continuïteitsrisico's (bv. Bezettingsrisico DisK) passen niet in dit tijd-per-voorval-model en worden apart behandeld.

**Vragen** — dieptetoets (verandert het antwoord het advies?).

John's voorkeur: low hanging fruit snel oppakken, mits ontwikkeling niet te lang duurt. Geen formeel opgelegde prioriteiten.

## Evidence Rules

- Important claims should be traceable to evidence where evidence is available.
- Assumptions must be explicit.
- Estimates must be labelled as estimates.
- Conflicting evidence must be preserved until resolved.
- Important decisions should be recorded in `decisions.md`.
- Bronsterkte in drie niveaus, expliciet benoemd: **gevalideerd** (twee onafhankelijke bronnen of directe bevestiging), **één bron** (naam + datum erbij), **aanname** (nog niet bevestigd).
- Een "Gevalideerd"-stempel op een procespagina betekent niet automatisch dat de onderliggende vraag gesloten is.
- Notion is de bron van waarheid, niet enig briefingdocument (incl. context.md of dit bestand) — bij twijfel Notion raadplegen.
- Een correctie moet op alle betrokken plekken worden doorgevoerd (systeempagina én procespagina/bevinding), anders ontstaan tegensprekende "Gevalideerd"-stempels.
- De 📥 Zandbak (Notion-database) is een informele staging-plek voor ruwe, nog niet verwerkte uitspraken (velden: Notitie, Verwerkt-checkbox). Een notitie met `Verwerkt = Nee` is per definitie ongevalideerd — behandel die als aanname, nooit als feit, totdat ze verwerkt is.

## Audience

primary_audience: John (opdrachtgever), management ID Logistics
secondary_audience: Armand (tweede aftekenpersoon)
technical_level: medium
domain_knowledge: high (publiek kent de interne TC-werking; doel is besluitvorming, niet kennismaking)

## Reporting Requirements

format: set van verbetervoorstellen per probleemcluster (Notion: Advies & Verbetervoorstellen), eventueel een presentatie
detail_level: elk voorstel herleidbaar naar cluster + bevinding + score
tone: feitelijk, onderbouwd, transparant over wat nog geblokkeerd is

## Project Terminology

Volledige begrippenlijst: zie context.md §6 en de Notion-systeempagina. Hier alleen de meest foutgevoelige verwarringen:
- **Dis** (Transpas-ritcategorie binnen FTL, ~10 stops/rit) ≠ **DisK** (de afdeling distributie klein, norm ~30 stops/rit).
- **XMS** (crossdock-tool, gekoppeld aan Transpas) ≠ **Sensolus** (GPS-tracking op trailers, géén Transpas-koppeling).
- **Zandbak** = de informele, nog-niet-verwerkte-notities-database (zie Evidence Rules) — niet te verwarren met een "bevestigde" bron.

## Enabled Specialists

- none (nog geen project-specifiek specialist-bestand aangemaakt; `agents/specialist_template.md` gebruiken als er behoefte ontstaat aan bv. terugkerende procesanalyse- of automatiseringsexpertise).

## Config Change Log

- date: 2026-08-20
  change: Eerste opzet van dit bestand, gemigreerd vanuit context.md (DEEL A) en de Notion-pagina "Probleem en Doelstellingen".
  reason: Initialisatie van de agent/projectstructuur (verzoek Fuad) zonder het bestaande werk te herstarten.
- date: 2026-08-20
  change: Na onafhankelijke Critic-review (Opus): scope uitgebreid met de derde/vierde context.md-bucket (§12), voorstel-analysemethode (roadblocks) en automatiseringscriterium toegevoegd aan Evaluation Criteria, Zandbak-definitie toegevoegd, verbatim-fout in de Doelstelling herstelt ("kunnen geven"), volatiele meeting-details verplaatst naar state.md, dubbele SQL-quota-vermelding elders verwijderd.
  reason: Kwaliteitscontrole vóór opleveren.
