# Using the skills

How to actually ask an AI assistant to do the modelling work, with
worked examples you can copy. Every command and number below was run against a
real installation.

## How you invoke a skill

You don't call a skill like a command. You describe the job in plain language
and your assistant matches it to a skill by its description:

> assess how well this CLEWs model is calibrated

If you'd rather be explicit, name it directly:

- **Claude Code**: `/assess-clews-calibration`
- **Codex**: `$assess-clews-calibration`

The catalogue of what's available is [SKILLS.md](../SKILLS.md).

## Where you need to be

Three separate things, worth keeping straight:

| Thing | Where it lives |
|---|---|
| **The skills** | Active automatically inside this repository. For other projects, run `./scripts/install-skills.sh` once. |
| **MUIOGO and your models** | The workspace the installer created: `~/muiogoai/MUIOGO`, with model data under `WebAPP/DataStorage/`. |
| **Your assistant session** | Wherever you start Claude Code or Codex. |

**You don't have to keep these straight — the assistant does it.** The installer
records where everything is, and the first thing your assistant does is ask:

```bash
muiogo-ai status
```

That prints the installation from any directory, with no server running, so you
can start your assistant wherever you like and simply describe what you want.
Working outside this repository just needs `./scripts/install-skills.sh` once, so
the skills come with you.

## Example 1 — Ask questions about a run you already have

The quickest way to see the value. Results sit on disk as CSV files, so nothing
needs to be running to read them. The results that ship with the demo case are
old, so solve its runs once first (a few seconds):

```bash
muiogo-ai serve --detach
muiogo-ai batch --case "CLEWs Demo" --runs REF,CO2TAX,RETRG
```

Then ask:

> Compare total CO2 emissions between the REF and CO2TAX runs of the CLEWs Demo
> case. How much does the carbon tax save over the whole period?

The assistant reads the result files and answers. The right answer is:

| Run | 2020 | 2035 | Total 2020–2035 |
|---|---|---|---|
| REF | 33,492 | 49,322 | 730,895 |
| CO2TAX | 21,248 | 32,950 | 513,337 |

So the carbon tax cuts cumulative CO2 by about 30%. Use this as a check that
your setup gives sensible answers before trusting it on your own country model.

The shipped results give 600,590 for CO2TAX instead. Numbers you did not
generate yourself are not evidence: when a comparison matters, solve again.

Follow-ups that work the same way: *"which technologies drive the difference?"*,
*"chart electricity generation by fuel for CO2TAX"*, *"write me two paragraphs
on this for a policy audience"*.

## Example 2 — Review a model's structure (a real skill)

This one uses the `clews-model-review` skill, which checks a model against a
reference for orphaned IDs, stranded commodities, unit slips, and solve status.
Ask:

> Review the CLEWs Demo model in ~/muiogoai/MUIOGO/WebAPP/DataStorage
> for structure and data consistency

The skill runs its bundled checker. You can also run it yourself:

```bash
python3 .agents/skills/clews-model-review/audit.py --datastorage ~/muiogoai/MUIOGO/WebAPP/DataStorage "CLEWs Demo"
```

On the demo model it reports 16 years (2020–2035), 30 technologies, 22
commodities, 4 scenarios all solving optimally — and one real finding: two water
commodities (`WTREVT`, `WTRGWT`) are produced but have no consumer, so they are
stranded. That is the kind of thing the skill exists to catch.

## Example 3 — Run a scenario

Start the server, then run one of the demo scenarios:

> Run the RETRG scenario on the CLEWs Demo case and tell me how it differs
> from REF

The `muiogo-run` skill handles it. By hand, the same thing is:

```bash
muiogo-ai serve --detach                                 # start the server
muiogo-ai run --case "CLEWs Demo" --run RETRG            # generate input + solve
muiogo-ai results --case "CLEWs Demo" --run RETRG --out ./retrg-results
muiogo-ai stop
```

## Example 4 — Build a policy scenario of your own

The `muiogo-scenarios` skill covers this. Ask:

> Create a scenario on a copy of the CLEWs Demo case with the carbon tax at four
> times its current level, run it, and chart the emissions against the original

It will copy the case first (scenario edits are permanent), seed a new scenario
from the existing tax one, scale the emission penalty, create a run that
activates it, solve, and chart. On the demo model, scaling the tax gives a
monotonic response: 730,895 tonnes with no tax, 513,337 at the shipped level,
268,245 at double, 215,949 at quadruple.

## Example 5 — An energy policy and the economy

This one uses both Philippine models and the link between them, with the
`og-clews-linked-run` skill. Ask:

> What does the Philippine coal phase-out do to GDP, to the price of electricity
> and to the budget? Check first that the two models can run together.

The assistant checks the pair and shows you a page of what works and what does
not, solves what is missing, makes a copy of the energy case that fits the
economy model, and shows you what the plan changes and costs before it runs
anything long. After your yes it solves the two models in turn until they agree,
and gives you a page of results: the main numbers, each of the nine connections,
and the figures as files.

Follow-ups that work the same way: *"let the budget pay half of the extra cost
for homes"*, *"add a carbon price and use the money for public works"*, *"put
the three scenarios side by side"*, *"which connection matters most?"*.

The commands behind it are in the [README](../README.md#run-the-energy-and-economy-models-together).

## If the assistant ignores the skill

- Name it explicitly: `/skill-name` in Claude Code, `$skill-name` in Codex.
- Check it's there: `./scripts/install-skills.sh --list`.
- If you just installed or changed a skill, restart the assistant so it
  re-reads them.
- Working outside this repository? The skills need installing first.

## What the skills will and won't do on their own

Every skill in this repository proposes and prepares; you decide. A skill may
edit files and commit locally, but it stops and asks before pushing to a
remote, opening a pull request, merging, launching a long computation, acting
across many repositories at once, or deleting anything.
