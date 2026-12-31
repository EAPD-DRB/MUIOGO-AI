# How MUIOGO-AI fits together

MUIOGO-AI lets an assistant, or a person at the command line, do everything MUIOGO's pages do and the
analysis around it: install the models, build and run scenarios, run the energy and economy models
together, and report the results. It adds no model code of its own.

```
skills            what to do and what to check          .agents/skills/
   |
muiogo-ai         short commands, no judgment           client/
   |
MUIOGO            the app, reached through its          pinned in scripts/MUIOGO_PIN
   |              web addresses only
   |-- CLEWs cases          energy, land and water       data, inside MUIOGO
   |-- OG country models    the economy                  each with its own Python
   `-- oglink               joins the two                part of MUIOGO, runs with MUIOGO's Python
```

**Why only web addresses.** They are what MUIOGO's own pages use, so a run started here is the same as
one started in the browser, and a fix in MUIOGO helps both. If an address is missing or broken, record it
in [API_ENDPOINTS.md](API_ENDPOINTS.md) and fix it in MUIOGO.

## What lives where

| What | Home |
|---|---|
| MUIOGO and the OG-CLEWs link (`oglink/`) | [EAPD-DRB/MUIOGO](https://github.com/EAPD-DRB/MUIOGO) |
| Economy models | OG-Core and one repository per country (OG-PHL, OG-ETH, ...) |
| Energy, land and water models | one repository per country (CLEWs-PHL, ...); `clews/countries/` here names the one case to install |
| OG and CLEWs skills | [EAPD-DRB/Model-tools](https://github.com/EAPD-DRB/Model-tools), copied here unchanged at `scripts/MODEL_TOOLS_PIN` |
| `muiogo-*` skills, `og-clews-linked-run`, the `muiogo-ai` command, the installer | here |

## The installation

One folder, `~/muiogoai` unless the user chose another, and one per machine:

```
~/muiogoai/
  MUIOGO-AI/       the client that the muiogo-ai command runs
  MUIOGO/          the app, with the link in oglink/ and the CLEWs cases in WebAPP/DataStorage/
  og-models/       one folder per country model, each with its own Python
  og-state/        which economy models are installed, and economy runs made in MUIOGO
  og-runs/         your own economy scenarios
  link-runs/       coupled scenarios and their results
  manifest.json    what is installed, where, and at which version
```

- **It shares nothing with a user's own checkouts.** It has its own port (5102; MUIOGO's own is 5002) and
  its own list of economy models. The installer writes that list's location in `MUIOGO/.env`, so it holds
  however MUIOGO is started. The installation is reached only through the `muiogo-ai` command, which
  carries the path of `manifest.json` inside it.
- **Every part keeps its own Python.** The link never imports an economy model; it starts the model's own
  Python.
- **OG-Core is not installed on its own.** Each country model brings the version it was calibrated with.

## The installer

`scripts/install.py` runs each project's own installer in turn and never repeats their steps.
`install.sh` and `install.ps1` only find a Python and hand over; `get.sh` and `get.ps1` are the one-line
start.

1. MUIOGO-AI: a copy in the installation, and its client.
2. MUIOGO: its own installer, at the version in `scripts/MUIOGO_PIN`.
3. Economy models: OG-Core's installer, one model at a time.
4. The link: checks that it is there and runs.
5. Registers the models with MUIOGO, installs the CLEWs case, solves the demo case, and checks that the
   link sees the models.

Every run repeats the checks: finished parts are skipped, missing or broken ones are fixed. Every run also
moves MUIOGO to the pinned version, except when someone changed it or switched its branch. Economy models
move only with `--update`.

**When MUIOGO gets a change that users need**, move `scripts/MUIOGO_PIN` to that commit, in its own commit,
after checking an installation with it. Until then installations keep the older version.

## Rules for skills

- A skill holds the judgment: what to run, what to check, what to say. The client does the mechanical
  work and holds none.
- Skills propose, and the user decides. The list of what needs a yes is in [AGENTS.md](../AGENTS.md).
- Name the installation in every result, and never use bare `muiogo`:
  [WORLD_DISCIPLINE.md](../.agents/skills/WORLD_DISCIPLINE.md).
