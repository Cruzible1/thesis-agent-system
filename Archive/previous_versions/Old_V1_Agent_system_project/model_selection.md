# Model Selection

version: 1.1
purpose: model recommendation, not automatic switching

## Default

```yaml
default_model: Sonnet 5
default_effort: medium
escalation_model: Opus 5
escalation_effort: high
```

Update names if available models change.

## Sonnet 5

Default for routine research, standard analysis, clear comparisons, defined implementation, Recorder work, report drafting, ordinary critique, and straightforward integration.

## Opus 5

Recommend when reasoning quality has unusually high downstream impact:
- initialization/project reconstruction;
- large conflicting context;
- difficult architecture;
- major strategic decisions;
- complex cross-workstream synthesis;
- highly ambiguous requirements;
- difficult final critique;
- costly-to-reverse decisions.

## Selection Check

```yaml
reasoning_complexity: low | medium | high
ambiguity: low | medium | high
context_complexity: low | medium | high
consequence_of_error: low | medium | high
synthesis_requirement: low | medium | high
current_model_sufficient: true | false
recommended_model:
recommended_effort:
reason:
```

Do not output this block for routine tasks unless a model change is genuinely useful.

## Escalation Discipline

Before recommending a stronger model:
1. check for missing context;
2. check for vague task specification;
3. fix those first;
4. escalate only if reasoning capability remains the bottleneck.

Prefer clear task + relevant context + Sonnet over vague task + excessive context + Opus.
