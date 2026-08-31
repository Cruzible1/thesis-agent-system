# Project Sources

Track evidence provenance here. Volledige inhoud staat in Notion en in het Claude-project "Truckcontrol" — hieronder alleen verwijzingen.

## Sources

### SOURCE-001
type: Notion-project (bron van waarheid)
title: Truckcontrol - ID Logistics
author_or_owner: Fuad, Jesse (onderzoekers); John (opdrachtgever)
date: lopend sinds juli 2026
location_or_link: https://app.notion.com/p/38fc76cb269080648109e497c2f5c2d5
status: active

#### Relevance
- Root-pagina met Hoofdmenu-database; alle inhoudelijke TC-data (Vragen, Bevindingen, Processen, Clusters, Advies, Observaties, Bron archief, Zandbak) leeft hier.

#### Used For
- Alle inhoudelijke Truckcontrol-feiten, -bevindingen en -vragen. NIET gedupliceerd in project_config.md/state.md/findings.md — daar alleen verwijzingen.

#### Reliability / Limitations
- Sectiepagina-ID's en databasekoppelingen: zie context.md §6 voor de volledige tabel (Bedrijfsstructuur & Systemen `38fc76cb269081ffb7c8f10708f4b7c1`, Processen `38fc76cb269081efb1bdd4bbd5f64b51`, Vragen `38fc76cb26908103add3cfc2d63b6dab`, Bevindingen `38fc76cb269081319ac1e5b9fe1f1ec0`, Planning & Vervolgstappen `38fc76cb269081f18328c4bf7a905fa2`, Advies & Verbetervoorstellen `399c76cb2690817fb8e4fd67a19579d6`, Observaties `3a6c76cb2690807ba0f5eb9741555d74`, Probleemanalyse/Clusters `39cc76cb269080fcabffed88b30a5505`, Bron archief `395c76cb269080f7b2d9dd11874d2fab`, Zandbak `03867574526d49dc846f5ece44867cd9`).
- De 📥 Zandbak (data source `collection://fe50777d-4409-456a-95fc-83731ef58b73`) is een informele staging-plek: alleen de velden Notitie en Verwerkt. Een notitie met `Verwerkt = Nee` is per definitie ongevalideerd — als aanname behandelen, nooit als feit. Stand 20-08 (live bevestigd via de Planning-pagina): de 11 notities zijn nog niet verwerkt.
- De vier .docx-bijlagen in het Bron archief zijn inmiddels alle vier verwerkt: drie zijn omgezet naar leesbare Notion-pagina's en doorgelezen (geen nieuwe inhoud), en `Bevindingen_van_Processpagina_terug_naar_archief.docx` is door Fuad omgezet en op 18-08 inhoudelijk tegen de live pagina's gecontroleerd (één ontbrekend gegeven — klachtendoorlooptijd — aangevuld). Alleen het cosmetisch hernoemen van de archiefpagina staat nog open (zie tasks.md, Huishouding).
- De weeknummers op de Planning & Vervolgstappen-pagina kloppen niet (kop zegt "Week 32" / "WEEK 35", terwijl 18–21 augustus in week 34 valt) — bij het naast elkaar leggen van het checklist-blok en de databasetaken kijk je dus naar twee verschillende weken. Het checklist-blok is de actuele bron, niet de database.

---

### SOURCE-002
type: condensed briefing (Claude Project doc)
title: Truckcontrol Notion project Context.md (= "context.md")
author_or_owner: samengesteld door Claude, op basis van Notion, in opdracht van Fuad
date: v3, 14-08-2026 (v1: 3-08, v2: 10-08)
location_or_link: Claude Project "Truckcontrol" → `Truckcontrol Notion project Context.md`
status: active — DEEL A/B stabiel, DEEL C bewust volatiel (niet vertrouwen zonder herquery)

#### Relevance
- Snelle onboarding-briefing: probleemstelling/doelstelling, methodische afspraken, projectstructuur, systeemlandschap, 9 clusters.

#### Used For
- Basis voor project_config.md (DEEL A) en delen van state.md/findings.md (DEEL B/C, met expliciete dateringen).

#### Reliability / Limitations
- Documenteert zelf dat DEEL C (aantallen, stand van zaken) al bij het schrijven verouderd kan zijn — altijd tegen Notion controleren. Zie findings.md FINDING-011 voor een expliciete tegenspraak met een recentere, informele bron (Wim/Said).

---

### SOURCE-003
type: sessiedocumenten (Claude Project "Truckcontrol", map `claude/`)
title: 12 gedateerde werkdocumenten, 12-08 t/m 20-08-2026
author_or_owner: Claude (in eerdere sessies), in opdracht van Fuad
date: 2026-08-12 t/m 2026-08-20
location_or_link: Claude Project "Truckcontrol":
  - `claude/2026-08-12-presentatie-john.md` — presentatie aan John (11 dia's, pptx)
  - `claude/2026-08-12-prioritering-onbekende-bevindingen.md` — bevindingscriterium (frequentie × TC-tijd) + weging 26 bevindingen
  - `claude/2026-08-14-controle-systeempagina.md` — volledige controle systeempagina tegen alle bronnen
  - `claude/2026-08-18-openstaande-vragen-eindfase.md` — live telling + haalbaarheidsbeoordeling vragen-track
  - `claude/2026-08-18-controle-wijzigingsvoorstellen-implementatie.md` — controle 54 wijzigingsvoorstellen (W1–W54) tegen live Notion
  - `claude/2026-08-18-afronding-batch-inhaalslag.md` — uitvoering batch-akkoord (DECISION-002)
  - `claude/2026-08-18-planning-vervolgstappen-status.md` — status Planning & Vervolgstappen-database
  - `claude/2026-08-19-opzet-vragen-per-afdeling.md` — live telling 95 openstaande vragen per afdeling (244 totaal)
  - `claude/2026-08-19-verbetervoorstellen-eerste-opzet.md` — 26-voorstellenconcept (nog niet in Notion)
  - `claude/2026-08-19-actiepunten-uit-beoordeling.md` — actiepuntenlijst A–G op hefboom gesorteerd
  - `claude/2026-08-19-takenlijst-eindfase.md` — takenlijst eindfase, Zandbak-verwerking, V2-splitsing en het nieuwe V27
  - `claude/2026-08-20-verwerking-chauffeursantwoorden.md` — verwerking chauffeursronde (DECISION-001)
status: active

#### Relevance
- Gedetailleerde onderbouwing achter elke entry in findings.md, decisions.md en tasks.md.

#### Used For
- Brongegevens voor de migratie naar de zes projectbestanden (dit initialisatiemoment, 20-08-2026).

#### Reliability / Limitations
- Chronologisch: latere documenten corrigeren eerdere aannames (bv. weeknummer-fout, taakstatus-optimisme, de XMS-sessie die van 19-08 naar 20-08 is verschoven). Bij tegenspraak telt de recentste, live-geverifieerde bron — en dat is Notion, niet een sessiedocument.

---

### SOURCE-004
type: externe bijlage (niet-Notion)
title: Wijzigingsvoorstellensysteempagina14082026_2.docx
author_or_owner: Fuad
date: 14-08-2026
location_or_link: brondocument voor `claude/2026-08-18-controle-wijzigingsvoorstellen-implementatie.md` (54 voorstellen, W1–W54, 11 pagina's)
status: active (verwerkt, zie DECISION-002)

#### Relevance
- Basis voor de 18-08-controle en het batch-akkoord.

#### Used For
- Traceerbaarheid van W-nummers die in findings.md/decisions.md worden aangehaald.

---

### SOURCE-005
type: lokale agent-scaffold (dit systeem)
title: Agent_system_project — README.md, project_instructions.md, agents/*, model_selection.md
author_or_owner: Fuad
date: gescaffold vóór 20-08-2026
location_or_link: lokale map "Agent_system_project" (verbonden via Cowork device-bridge)
status: active

#### Relevance
- Definieert de agentrollen (Orchestrator, Recorder, Researcher, Analyst, Executor, Integrator, Critic, Writer, Specialist) en de operationele regels (agent_rules.md, Agent_structure.md) die bij deze migratie zijn toegepast.

#### Used For
- Format en regels voor project_config.md, state.md, tasks.md, findings.md, decisions.md, sources.md zelf.

#### Reliability / Limitations
- `model_selection.md` adviseert Opus 5 (high effort) voor "initial project reconstruction/migration"-taken zoals deze. Deze migratie is uitgevoerd met Sonnet plus een onafhankelijke Opus-Critic-controlestap achteraf, in plaats van met Opus als primair model — zie tasks.md, Completed (20-08).
