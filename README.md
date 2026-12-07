# bot_army_library_intelligence

Shared intelligence code for the Bot Army, lifted out of `bot_army_claude_bridge`.

The bridge answers 146 NATS subjects from one 6,837-line module. The intelligence family —
`bridge.nexus.intelligence.*`, 35 subjects — is the largest part of it that has nothing to do with
task, project, RPG or graph management. This repository is where that code moves to.

**Nothing on the wire changes when a module lands here.** The subjects stay
`bridge.nexus.intelligence.*` and the bridge keeps answering them. Moving the code first is what
makes the later subject move cheap: the boundary gets proven while the wire is still free to stay
put. The analysis that led here, with every subject and reply shape, is
`elixir_bots/.scratch/decouple-bridge-services/01-the-subject-contract.md`.

## Modules

| Module | What it owns |
|---|---|
| `BotArmyLibraryIntelligence.Blackboard` | Theories and evidence in NATS KV (`INTELLIGENCE_BLACKBOARD`), standing computed from the evidence attached to each claim |

## Use

```elixir
{:bot_army_library_intelligence, path: "../bot_army_library_intelligence"}
```

There is no release and no salt state. A library change reaches production when the bots that
depend on it are redeployed (`make deploy-bot BOT=<bot>`).

## Tests

```
make test      # mix test
make check     # compile + credo --strict + format --check-formatted + test
```

The Blackboard tests use an injected KV (`FakeKV`), so the suite needs no broker.
