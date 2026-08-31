# Project Decisions

Store explicit approved decisions. A recommendation is not a decision until it is approved.

## Decisions

### DECISION-001
status: active
date: 2026-08-20
decision_maker: Fuad

#### Decision
- De vijf betrokken Chauffeurs-vragen (boardcomputer-bericht niet aangekomen, LogiBase vs. WhatsApp, communicatie-verbeterpunten, navigatie/route, pompwagens/sleutels) zijn op status `Beantwoord Algemeen` gezet — in plaats van `Validatie Algemeen` — ondanks spreiding in de individuele chauffeursantwoorden. Dit was expliciet Fuad's instructie: spreiding in individuele meningen wordt niet als reden gezien om de vraag open te houden.

#### Rationale
- Voorkomt dat drie individuele, uiteenlopende chauffeursmeningen de vragenlijst blijvend openhouden.

#### Supporting Evidence
- `claude/2026-08-20-verwerking-chauffeursantwoorden.md` ("Status is desondanks op `Beantwoord Algemeen` gezet in plaats van `Validatie Algemeen`, op uitdrukkelijk verzoek van Fuad").

#### Impact
- 5 vragen gesloten op `Beantwoord Algemeen`; precedent voor toekomstige chauffeursrondes. Het onderliggende wegingsprincipe (hoe zwaar chauffeurssentiment telt) is zelf toegepast maar nog niet los als blijvende regel bevestigd — zie findings.md FINDING-015.

#### Replaces
- none

---

### DECISION-002
status: active
date: 2026-08-18
decision_maker: Fuad

#### Decision
- Batch-akkoord op de resterende open punten uit de 14-08-controle van de systeempagina: W6 (zes nieuwe rijen rollentabel), W15/W48 (Euromaster-antwoord bijwerken), W18 (FTE-nuance DisK toevoegen — gedeeltelijk, zie Impact), W25 (FTL-labels op de overzichtstabel), W44 (afvalbak-bevinding koppelen aan cluster), W45 (PowerBI-pagina verwijzen naar bestaande beantwoorde vraag), W51 (bevestigd dat "mogelijk" in de titel terecht blijft staan), W54 (MNO-lijst toevoegen aan Retouren & geweigerde zendingen én Manco-proces).

#### Rationale
- Editorial/data-hygiëne-akkoord; geen aparte inhoudelijke onderbouwing per punt nodig, uitgevoerd zoals voorgesteld in de controle.

#### Supporting Evidence
- `claude/2026-08-18-afronding-batch-inhaalslag.md`, `claude/2026-08-18-controle-wijzigingsvoorstellen-implementatie.md`

#### Impact
- Systeempagina en rollentabel bijgewerkt op 18-08. W18 is alleen op de systeempagina doorgevoerd, NIET op de bevinding "Bezettingsrisico DisK" en de DisK-procespagina — dat blijft een openstaand actiepunt (zie tasks.md, Huishouding, en findings.md FINDING-012).

#### Replaces
- none

---

### DECISION-003
status: active
date: 2026-08-10
decision_maker: Fuad

#### Decision
- De ideale FTE voor DisK wordt op 3 gehouden (streefgetal, niet het huidige feitelijke aantal).

#### Rationale
- Vastgelegd op de Advies & Verbetervoorstellen-werkinstructie ("update 10-08-2026 (Fuad): wordt nu op 3 gehouden") en herbevestigd op de systeempagina (W18, 14-08: "Ideale FTE is 3 — bevestigd door Fuad"). NB: context.md §12 plaatst dit onderwerp zelf onder "Alleen als context, signaleren zonder uitzoeken" (management/HR-besluit) — het is dus mogelijk geen projectbeslissing in de zin van dit bestand, maar een gegeven vanuit management waar het project alleen naar verwijst.

#### Supporting Evidence
- Notion, Advies & Verbetervoorstellen-werkinstructie; systeempagina W18.

#### Impact
- Geldt als DisK-bezettingsdoel voor de rest van het onderzoek.

#### Replaces
- none. Dit besluit vervangt de onderliggende, niet-verzoende schattingen (Bjorn 1–2 bij drukte, Jop 3 vanwege neventaken) NIET — die tegenspraak over hoe het streefgetal is onderbouwd, staat nog open. Zie findings.md FINDING-012.

---

### DECISION-004
status: active
date: 2026-08-21
decision_maker: Fuad

#### Decision
- V28, V30, V31 en V32 zijn goedgekeurd en toegevoegd aan Notion (Advies & Verbetervoorstellen), elk gekoppeld aan hun Probleemcluster en (waar beschikbaar) Onderbouwende bevinding.
- V33 ("Overmacht-/coulancecriteria vastleggen en delen met TC") is volledig ingetrokken als voorstel — niet alleen herschreven. Reden: TC heeft geen direct klantcontact; CS is altijd de enige tussenschakel richting de klant. Er is dus, anders dan bij V12, geen enkele TC-operationele beslissing die van deze classificatie afhangt — het voorstel legde ten onrechte een CS-eigen verantwoordelijkheid (hoe en wat bij een klant afgehandeld wordt) bij TC. De onderliggende bevinding (CS_VRAGEN, overmacht-/coulancecriteria) blijft bestaan, maar hoort als context/mededeling bij CS, niet als TC-knelpunt.
- V29 ("Onafhankelijke steekproef op de nalevering-KPI") wordt behouden, maar expliciet gemarkeerd als buiten de onderzoeksscope — niet als normaal gescoord voorstel aan de Advies-database toegevoegd. Reden: dezelfde afweging als bij V33 (het gaat over CS's eigen registratieproces), maar hier is de KPI-betrouwbaarheid zelf wel relevant voor het rapport als constatering, vandaar behouden-met-label in plaats van intrekken.

#### Rationale
- TC/CS-scope-knip (staand projectprincipe, herbevestigd 21-08 door Fuad): hóe een zaak met de klant wordt afgehandeld en wie de criteria bepaalt, ligt bij CS; TC's rol stopt bij signaleren/doorgeven. Een voorstel dat een CS-beslissing als TC-taak framet, hoort niet in TC's advies-set.
- Onderscheid V29 vs. V33: V29 raakt een cijfer (98%-KPI) waar TC/management op leunt voor eigen rapportage — dat blijft relevant als constatering, ook al ligt de oplossing bij CS. V33 heeft geen enkel TC-aangrijpingspunt meer zodra vaststaat dat TC nooit rechtstreeks met de klant handelt.

#### Supporting Evidence
- CS-sessie 19/20-08 (CS_VRAGEN, Notion) — bron van zowel V29 als V33's onderliggende bevinding; findings.md FINDING-017.
- Fuad, 21-08: "TC heeft niet direct te maken met de klanten dat is de taak van cs voor de duidelijkheid. Als iets niet goed gaat en contact met de klant is nodig, dan is CS de tussenschakel."
- Nieuwe Notion-pagina's: V28 `https://app.notion.com/p/3c3c76cb2690811ab46ded5a2a5babfe?pvs=204`; V30 (page id `3c3c76cb-2690-812f-a5e1-d4c27f9c7be4`); V31 (page id `3c3c76cb-2690-8110-9cd2-fdf41666ed10`); V32 (page id `3c3c76cb-2690-81b6-b9ba-e69644154427`).

#### Impact
- Notion Advies & Verbetervoorstellen-database gaat van 4 naar 8 voorstellen. V33 vervalt uit de telling (was 33 voorstellen in de aanvullende set, wordt 32; zie ook report/aanvullende-verbetervoorstellen-21-08.md). V29 blijft lokaal gedocumenteerd maar telt niet mee als Notion-voorstel. Zie tasks.md en state.md voor de bijgewerkte tellingen.

#### Replaces
- none.
