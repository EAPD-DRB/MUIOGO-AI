# MUIOGO's web addresses

What each one expects and returns, learned by using them without a browser. The client in `client/`
uses these. MUIOGO's version is the one in `scripts/MUIOGO_PIN`.

Base address: `http://127.0.0.1:5102` in an installation, `http://127.0.0.1:5002` for a MUIOGO of your own
(the `PORT` setting). `<root>/.venv/bin/python API/app.py` starts it without opening a browser.

## Session model

- Flask cookie session; one key: `osycase` = the selected case name.
- `GET /getSession` → `{"session": <case-or-null>}` — works cold, also a good
  readiness probe.
- `POST /setSession` `{"case": "CLEWs Demo"}` → `{"osycase": "CLEWs Demo"}`.
  404 if the case directory doesn't exist; `{"case": null}` clears.
- Most read/run endpoints take `casename` explicitly and work from a cold
  session. **Session-gated** (403/400 unless `osycase` matches): `copyCase`,
  `deleteCase`, `downloadCSVFile`, `downloadResultsFile` (and other download
  routes by the same pattern).

## Cases and runs

| Endpoint | Method | Payload / params | Returns |
|---|---|---|---|
| `/getSession` | GET | — | `{"session": name-or-null}` |
| `/setSession` | POST | `{"case": name}` | `{"osycase": name}` |
| `/getCases` | GET | — | `["CLEWs Demo", ...]` |
| `/copyCase` | POST | `{"casename": name}` (session must match) | message; creates `<name>_copy` |
| `/deleteCase` | POST | `{"casename": name}` (session must match) | message |
| `/generateDataFile` | POST | `{"casename", "caserunname"}` | writes `res/<run>/data.txt` |
| `/run` | POST | `{"casename", "caserunname", "solver": "cbc"\|"glpk"}` | see below |
| `/getResultCSV` | POST | `{"casename", "caserunname"}` | list of result CSV names |
| `/downloadCSVFile` | GET | `?caserunname=<run>&file=<name>.csv` (session-gated) | CSV bytes |
| `/downloadResultsFile` | GET | `?caserunname=<run>` (session-gated) | raw `results.txt` |
| `/createCaseRun` | POST | `{"casename", "caserunname", "data"}` (see `create_run` in `client.py`) | message |
| `/validateInputs` | POST | `{"casename", "caserunname"}` | the input checks, as text |
| `/batchRun` | POST | `{"modelname", "cases": [runs]}` | time and logs, no status per run |

### `/run` semantics (important)

- **Synchronous**: the request blocks until the solver finishes: about a second for
  the demo case, minutes for a country. The client waits as long as it takes.
- **HTTP status is not the run status**: solver failures still return 200.
  The JSON body's `status_code` (`"success"`/`"error"`) is the real signal;
  `timer` carries the solver's result line, `glpk_message`/`cbc_message` the
  solver stdout.
- **Solver choice**: `"cbc"` is the GUI default and works — it preprocesses
  `data.txt` → `data_processed.txt`, builds `lp.lp` with glpsol `--check`,
  solves with CBC. `"glpk"` does not work (checked on 31 December 2026):
  it gives the unprocessed `data.txt` to a model that needs
  the processed one, and stops with "no value for MODExTECHNOLOGYperFUELout".
  MUIOGO#468 is closed, but the demo case still fails this way.
- Re-running deletes the run's previous results first.
- `/batchRun` solves with CBC, several runs at a time, as many as the computer's
  cores and memory allow (`MUIOGO_BATCH_WORKERS` overrides). It gives no status for
  each run, so look for each run's results.
- Both rebuild the solver's input only when the model or its data changed; the log
  says `reused` or `rebuilt`.

MUIOGO's installer sets up the two solver programs (`glpsol` and `cbc`), and MUIOGO finds them by itself.

## Economy models (`/ogc`)

MUIOGO already tracks which OG country models are installed, so tooling should
read and write that registry rather than keeping its own list.

| Endpoint | Method | Notes |
|---|---|---|
| `/ogc/getCalibrationCatalog` | GET | what can be installed; rows under **`countries`**, read live from the upstream register |
| `/ogc/getInstalledCalibrations` | GET | what IS installed; rows under **`calibrations`** — a different key from the catalogue, so handle both |
| `/ogc/registerLocalCalibration` | POST | adopt a model already on disk: `{country_id, country_name, local_path, package_name, run_uv_sync}` |
| `/ogc/installCalibration` | POST | install a new one via the upstream OG-Core installer |
| `/ogc/getInstallStatus` | GET | `?install_id=` — both of the above are **asynchronous jobs** |

Two things that will bite:

- **The two list endpoints use different keys** (`countries` vs `calibrations`).
  A client that only reads one silently reports nothing installed.
- **Registration is asynchronous.** `registerLocalCalibration` returns an
  `install_id` immediately; the registry file
  (`<og-state>/og_calibrations_installed.json`) appears only once the job
  finishes. Poll `getInstallStatus`, or re-read the registry, rather than
  checking straight after the call.
- **Updating a model.** `/ogc/refreshCalibration` with `{"country_id": "PHL"}` only
  checks, and says in `updatable` if MUIOGO may update it. With
  `"check_only": false` it updates: it pulls the newest version and brings the
  model's Python up to date, as a job like an install. It refuses a folder with
  local changes, or on a branch that follows no remote one, and says why in
  `update_blocked_reason`.

The registry's location comes from `MUIOGO_OG_DATA_DIR` (default
`~/.muiogo/og-state`), and models from `MUIOGO_OG_MODELS_DIR` (default
`~/.muiogo/og-models`). A server started without those pointed at the right
place will not see models registered elsewhere.

## Energy models from a country's repository (`/clews`)

The CLEWs twin of `/ogc`: where `/ogc` installs code (an OG model repo with its
own venv), `/clews` installs data — case archives from a country repository,
downloaded and sha256-verified by the server, then imported through the same
pipeline the GUI's restore uses (MUIOGO PR #519). The server finds what a
repository ships by reading the repository itself (PR #542): a folder holding
a `SHA256SUMS` and MUIO archives is a version, the newest being the most
recently changed in the repository's history; a repository that carries a
`clews-country.json` is read from that instead. Remote repositories are read
through a blobless git clone kept under `~/.muiogo/clews-state/scan-cache/`
(no GitHub API, no token for public repos); the derived menu is cached for an
hour. The register of known repositories is MUIOGO's own
`scripts/clews-repos.json`, read from its main branch by default. The browser
page for all of this is `#/ClewsInstall` (Home → the download button); the
client's `muiogo-ai clews …` commands drive the same endpoints.

| Endpoint | Method | Notes |
|---|---|---|
| `/getVersion` | GET | `{muio_version, accepted_case_versions}` — check before sending archives |
| `/clews/getCountryCatalog` | GET | rows under **`countries`** from the register (`MUIOGO_CLEWS_CATALOG_URL`, default MUIOGO's `scripts/clews-repos.json` on main; an empty value means no register → `catalog_source: "none"`), each tagged with this machine's install state |
| `/clews/getInstalledCountries` | GET | rows under **`cases`** — every case with provenance, reconciled against DataStorage on each read; hand-added cases show `managed: false` |
| `/clews/inspectSource` | POST | `{source_type: catalog\|repo_url\|local_path, ...}` → the menu (vintages newest first, cases, collisions, version gate), nothing downloaded; `discovered: true` when read from the repository's contents rather than a manifest, `ordering: date\|name\|manifest` |
| `/clews/installCountry` | POST | same body + optional `vintage`, `cases[]`; **asynchronous job**, checksum mismatch installs nothing, existing cases report `already_exists` |
| `/clews/getInstallStatus` | GET | `?install_id=` — per-case `results` on completion |
| `/clews/checkCountryUpdate` | POST | `{casename}` — compares recorded vs published checksum; check-only |
| `/clews/cancelInstall` | POST | `{install_id}` |

There is deliberately no unregister and no overwrite: the installed list follows
the disk (remove a case with `/deleteCase`), and replacing a case is a
deliberate delete + reinstall.

## The link (`/oglink`)

MUIOGO's link pages use these. The skills use `muiogo-ai link` instead, which runs the same code. They are
described in MUIOGO: `API/Routes/OGLink/` and `oglink/README.md`.
