---
name: og-clews-linked-run
description: "Joins a country's CLEWs case and its OG-Core economic model with the OG-CLEWS link (oglink): checks if the two can run together, makes the joint baseline, and runs scenarios in both until they agree. Use when asked what an energy, climate, land or water policy does to GDP, households or the budget, what an economic reform does to the energy system, to couple the two models, or to connect or calibrate them to each other."
---

# Run coupled OG-CLEWS analyses

The link (`oglink`) is part of MUIOGO: it lives in `<workspace>/MUIOGO/oglink` and runs with
MUIOGO's own Python, exactly as MUIOGO's app runs it, so the app and the assistant use one copy.
It is deliberately ogcore-free: it never imports the macro model, it **subprocesses the OG
model's own interpreter**. So two environments are in play and must stay separate: MUIOGO's
(which runs the link) and each OG country model's. The link is developed in ogclews-link and
released into MUIOGO; `MUIOGO/oglink/SYNCED_FROM` names the release.

## Which world

This skill acts on **one** world: the runtime installation reached by `muiogo-ai`,
unless the user explicitly asked for their own live one (`muiogo-live`). Never use
bare `muiogo`, and never fall back to it. Every command prints a `world:` line to
stderr — read it, and name that world when you report results. The CLEWs runs you
feed the link and the OG models registered with it belong to that one world; never
mix paths from two. Full rules: `../WORLD_DISCIPLINE.md`.

Orient first (`muiogo-ai status`, see `muiogo-workspace`). It reports whether a link
and OG models are installed; without both, a coupled run is impossible and you
should say so rather than improvise.

## Check the prerequisites before anything else

This is where coupled runs actually fail, so check first. Everything goes through
`muiogo-ai link`, which finds the link, the runs and the models of this installation by
name; never type paths.

```bash
muiogo-ai link models
```

The link finds each OG model the way MUIOGO does: a link inside an installation reads
that installation's registered models and no other, so it cannot pick up a model from
another MUIOGO on the machine. A registry file (`./og_model_registry.json`, which the
installer also writes) only fills in models MUIOGO has not registered; `$OGLINK_MODEL_REGISTRY`
names a development override, and every run prints which source it used.

You need an OG model whose calibration is **multi-industry**, with electricity as its own
industry. The list says so for each model:

```
[x] og-phl  ogphl  0.1.1  calib=ogphl_multi_industry_parameters.json  couplable=1
```

`couplable=1` means the two can be joined. With one industry the link refuses to run: a power plan cannot reach
an electricity industry that is not there. A country repo that ships a multi-industry
parameter file (OG-PHL and OG-ETH do) is picked up automatically; one that does not is
single-industry. Never assume either way: read the flag.

Also read the qualifiers, not just the flag. A model can be couplable and still
approximate: a consumption good that is only partly electricity is reported as DILUTED,
meaning the demand-side wedge is a proxy. Pass that caveat on when you report results.

If it really is `couplable=0`, say so plainly: the installed OG model has one industry, so it cannot be joined to
CLEWs until there is a calibration with several.

Whether a real multi-industry calibration exists, and how to build one, is
`og-multi-industry-calibration`; running it is `og-run`.

## The three steps

```bash
muiogo-ai link preflight --case <case> --base <base run> --policy <policy run>
muiogo-ai link connect   --case <case> --base <base run> --policies <policy run>
muiogo-ai link simulate  --case <case>_linked --clews <policy run>_LINKED
```

`muiogo-ai link` fills in the country, the solved economy, the folders and the server, and prints what it
filled in. Anything you type yourself wins. `--help` after a command shows the link's own help. Afterwards:

```bash
muiogo-ai link scenarios          # every scenario that was run, and a page that sets up to four side by side
muiogo-ai link results "<name>"   # the figures and tables of one
```

### 1. preflight: can the two run together?

Ten seconds, solves nothing, safe to run at any time. It says which of the nine connections work, whether the two
models describe the same country, and what to do next, with the command. It writes `preflight.html`: show that
page to the user. (The page has eight lines, because demand of homes and of industries share one.)

- **Not ready**: it lists each problem with its fix. Fix those first; no command runs without them.
- **Far apart** (one model's sector grows much more than the other's): the run works and the answer for that
  sector is weaker. Say so in the result. Do not change a calibration to close a gap unless the user asks.
- Electricity gaps matter for an energy plan. Gaps in farming matter for a land or food plan.

### 2. connect: once for a country

It makes a copy of the case, `<case>_linked`, in which both models use one price of equipment and one past. The
user's own case does not change. It solves CLEWS once or twice for the base run and once for each policy. Do it
again only when the OG baseline or the CLEWs base run changes, under another `--name`: it never writes over a
linked case, because that case holds people's policies.

New policies are made **in the linked case**, with `muiogo-scenarios`. `link scenarios` says from which case and for which
economy each linked case was made. A case that ends in `_loop` is the link's own working copy: leave it alone.

### 3. simulate: every scenario

| The question | What to give |
|---|---|
| An energy, land or water policy | `--clews <run or scenario of the linked case>` |
| An economic reform | `--og <OUTPUT_REFORM folder>`: solve it first with `og-run`, against the same OG baseline |
| Both together | both |
| Who pays the extra cost | `--budget-pays "electricity in homes=50"`, and `--budget-money` for where the budget finds it |
| A carbon price in CLEWs | `--carbon-money`: who gets the money. The run stops without it |
| What each connection adds | `--each-channel`: a few more solves of the economy |
| The same scenario again, or a variation | `--from "<name>"`, plus what changes. `link scenarios` lists the names |

Run it with `--dry-run` first: it says in words what the plan changes, what it costs, what electricity is made from with it
and without it, what is missing, and how long the last run took here. It solves nothing. Show that to the user, then ask for the go.
Read the electricity line against the plan's name: a "phase-out by 2040" can leave coal in 2040, or burn more of it before.

The two models are then solved in turn. It stops when no demand differs by more than 1% (`--close-enough`), or
after six rounds (`--rounds`). `loop.html` shows the progress and refreshes by itself: give the user its path at
the start.

**How long.** Each round solves CLEWs once and the economy once, and most scenarios need two to four rounds. The dry run says
how long the last one took on this machine. Propose the command with its duration and wait for the go.

**Workers.** The default is 7 processes. Never pass `--workers 1`.

**Which OG-Core.** `uv sync` or `uv run` in the country repo can replace its OG-Core. The run prints the versions
it used; check them before you report.

## The solved economy

`preflight` and `connect` need a solved OG baseline with several industries. `muiogo-ai link baselines` lists them.
The newest one made by the country's own example or on MUIOGO's OG page is used by itself, and a linked case keeps the one it was
linked to; a baseline from your own script has to be named with `--og-baseline <folder>`. With none, solve the country's multi-industry example first (`og-run`).

The first solve can print `nan` for a few minutes: the first starting guess failed and the next one is tried. Let
it go on. It has failed only when the run stops with an error. "Failed to retrieve population data from UN" is no failure either: the
model reads the same data from an archive on GitHub.

## Reading the outcome

Results are in `<workspace>/link-runs/scenarios/<name>/`:

| File | What it holds |
|---|---|
| `results.html` | **start here**: the main results, then what each connection sent and what came of it. Show it to the user |
| `results.csv`, `figures/` | the same numbers, and each figure as a file for a report |
| `scenario.json` | everything needed to repeat the scenario, and the answer |
| `loop.html` | the rounds, and how close the two models are |
| `round<last>/coupled/macro_table.csv` | the economy model's own table. Its GDP is at each year's own prices: quote GDP from `results.csv` |
| `round<last>/clews/csv` | the CLEWs plan that goes with it |
| `round<last>/coupled/oglink_manifest.json` | every input, every connection, the versions |
| `each_channel/each_channel.csv` | what each connection adds, by year |

To compare scenarios, use `muiogo-ai link scenarios` and show its `scenarios.html`; `scenarios.csv` beside it has one row
for each scenario and result. Do not draw these figures again by hand. The final CLEWs plan is also a run of the linked
case in MUIOGO, with the scenario's name. It is an answer: do not use it as the policy of another scenario.

A scenario travels with its linked case: whoever gets the case (MUIOGO's export) sees it in their own list and can run
it again by name.

Use the two results of the **last round together**. The policy run in the linked case is the plan *before* the
economy reacted. When interpreting:

- **Did they agree?** The end of the run says so, and `scenario.json` has it under `agreed`. If not, say how far
  apart they were.
- **Always a change from the baseline**, for a named year, never a forecast.
- **Name a year before the debt rule, or give the rule's part.** From a set year on (2036 for the Philippines, shaded in the
  figures) the economy changes public services every year to bring public debt back to its target, with the scenario and without it.
  `results.html` says how much the scenario adds to that, in % of GDP. Less than a tenth of the change in GDP: later years stand, and
  you give both numbers. More: they mostly show how the debt is paid, so lead with the last year before the rule. But check that the
  plan has done its work by then. If it has cost little so far, GDP can be up in that year and down later: give both years.
- **Three costs, one plan.** The preview gives the cost before the economy answers. *Extra cost of the plan* in the results is what the
  same services cost more. The table in the log is the change in all spending, which is less, because people use less. Quote the second.
- **Read the `[check]` lines** in the log: they name inputs that look wrong. Pass on those that touch the answer.
- **Say which connection produced the effect.** `--each-channel` measures it. The meaning of each is in the link's
  `docs/the-nine-connections.md`, with a picture of each to show the user.
- **A connection that did nothing is named.** "Adds nothing in this scenario" is right for the carbon price when the
  plan has none. For another one, find out why before you report.
- **Know the limits** in `docs/connections.md`, "Known limits": homes react strongly to prices and firms do not. Homes spend a fixed
  part of their budget on electricity, so their total bill hardly moves in the model: report the price and the use, not the bill.
- **Direction matters.** A `clews->og` result is the economy responding to the
  energy system. An `og->clews` result is the energy system responding to the
  economy. Do not describe one as the other.
- **Is this run still current?** `scenario.json` has the version of the link under `started_from`, `versions`. If
  `git -C <workspace>/MUIOGO log --oneline <version>..HEAD -- oglink/oglink` lists anything, the link has changed since. Then run
  the scenario again with `--from "<name>"` before you report it, or before you compare it with a new one: it takes minutes, and it
  says at the end if the answer is the same. A run on an older calibration is history: say so.
- **Tabulate from the run's own outputs**, not the `OUTPUT_BASELINE` / `OUTPUT_REFORM` layout that
  `og-scenario-report` expects. For multi-industry consumption quote `p_tilde·C`, not raw `C`.

## One pass, without going back to CLEWs

`muiogo-ai link run coupled --case <case> --base <run> --reform <run>` sends a plan to the economy once. It is quick,
and good for a first look or for development. CLEWs does not answer, so do not call it a coupled result.
`muiogo-ai link list` names the older experiments with one connection each (`energy_price`, `carbon`, `health` and
others). They are for studying a mechanism.

## Handing off

- Solving the CLEWs runs the link needs → `muiogo-run`.
- Building the CLEWs scenarios first → `muiogo-scenarios`.
- Interpreting the CLEWs half → `muiogo-analyze`.
- Building or checking an OG calibration → `og-country-calibration` (single-industry)
  and `og-multi-industry-calibration` (multi-industry); `og-run` to run either.
- An OG solve that will not converge → `og-solver-diagnosis`.
- Explaining what the linkage means conceptually → `muiogo-explain`.

## Platform

The same commands on macOS, Linux and Windows.

## Checklist

Copy this and work through it:

```
- [ ] `muiogo-ai link models` shows the OG model.
- [ ] couplable=1, and its qualifiers read. If couplable=0: find or build the multi-industry
      calibration (og-multi-industry-calibration), then register and check again.
- [ ] Both CLEWs runs solved and holding results. If not: muiogo-run, then check again.
- [ ] A solved OG baseline with several industries. If none: og-run (propose it with its duration).
- [ ] `link preflight` is not red. Its page shown to the user.
- [ ] A linked case exists for this OG baseline. If not: `link connect`, after the go.
- [ ] `link simulate --dry-run` shown to the user, with the expected duration. Launch only after the explicit go.
- [ ] The run says the two models agree, or the report says how far apart they are.
- [ ] `results.html` shown to the user.
- [ ] Results read from the last round of both models, as a change from the baseline.
```

## Approval gates

Propose, draft and prepare; the user decides (this repository's `AGENTS.md`). Registering a
model and inspecting experiments and channels is free. Stop and ask before launching any coupled
run or any OG solve (propose the command and the expected duration), and before pushing, opening
a PR, merging or deleting anything.
