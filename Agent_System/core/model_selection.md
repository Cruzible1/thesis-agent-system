# Model Selection

This file is an advisory capability policy. It does not switch the model selected by a platform, user interface, or API.

## Capability tiers

### Standard

Use the fastest capable general model for:

- routine research and extraction;
- straightforward analysis;
- file updates and implementation with clear acceptance criteria;
- summaries and ordinary writing;
- Recorder checkpoints.

### Strong reasoning

Recommend a stronger reasoning model or higher reasoning setting for:

- conflicting evidence;
- architecture or strategy choices;
- complex dependency planning;
- ambiguous reconstruction;
- difficult debugging with several plausible causes;
- synthesis across many sources;
- material recommendations.

### Highest assurance

Use the strongest suitable model plus independent verification for:

- initialization from fragmented or inconsistent history;
- irreversible or high-consequence decisions;
- safety, security, legal, medical, financial, or compliance-sensitive work;
- final external deliverables where errors have significant cost.

## Assessment format

```yaml
model_assessment:
  current_capability: <standard|strong_reasoning|highest_assurance|unknown>
  recommended_capability: <standard|strong_reasoning|highest_assurance>
  escalation_recommended: <true|false>
  reasons:
    - <ambiguity, consequence, evidence conflict, verification burden>
```

If the current platform cannot switch automatically, tell the user that escalation is recommended and why. Continue only when the current capability is still adequate or the user accepts the tradeoff.

Do not escalate solely because a project looks large. Escalate for the difficulty and consequences of the specific task.
