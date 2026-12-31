# Where a solve leaves its results

What lands where when a run is solved with CBC, shown with the CLEWs Demo case. Analysis skills read these
files, directly or with `muiogo-ai results`, never the web pages.

## Layout

```
WebAPP/DataStorage/
├── Parameters.json, Variables.json,        # app-level definitions
│   Duals.json, Indicators.json
└── <case>/                                 # e.g. "CLEWs Demo"
    ├── genData.json                        # case definition (osy-casename, ...)
    ├── R.json, RY*.json, RT*.json, ...     # parameter data by dimension group
    ├── view/                               # saved GUI views
    └── res/
        └── <run>/                          # e.g. REF, CO2TAX (one per scenario run)
            ├── data.txt                    # generated MathProg data (generateDataFile)
            ├── data_processed.txt          # preprocessor output (CBC path)
            ├── lp.lp                       # LP file built by glpsol --check (CBC path)
            ├── results.txt                 # raw solver solution
            ├── RUN.json                    # what made it: written by muiogo-ai, not by MUIOGO
            └── csv/                        # parsed results, one CSV per variable (36 for the demo)
```

## Result CSVs

- One file per OSeMOSYS output variable: `NewCapacity.csv`,
  `AnnualTechnologyEmission.csv`, `Demand.csv`, `RateOfActivity.csv`,
  `TotalCapacityAnnual.csv`, ... (36 for the demo case).
- Long/tidy format. Header = dimension letters + variable name; one row per
  index combination. Examples observed:
  - `NewCapacity.csv`: `r,t,y,NewCapacity` → `RE1,MINCOA,2020,473.04`
  - `AnnualTechnologyEmission.csv`: `r,t,e,y,AnnualTechnologyEmission` →
    `RE1,MINCOA,CO2,2020,24583.04`
- Dimension letters follow OSeMOSYS sets: `r` region, `t` technology, `f` fuel,
  `e` emission, `y` year, `l` timeslice, `m` mode, `s` storage.

## Lifecycle facts that matter to tooling

- `POST /run` deletes the run's previous results before solving; a missing
  `results.txt`/`csv/` after a run means the solve failed even if HTTP was 200.
- `data.txt` regeneration is deterministic: regenerated file was byte-identical
  to the shipped demo one.
- Timestamps on `res/<run>/` files are the reliable "when did this last solve"
  signal.
- Case names may contain spaces ("CLEWs Demo") — always quote/encode paths.

## Stored results can be older than the input data

**The demo case ships old results.** Total CO2 over all years, in tonnes (checked on 31 December 2026):

| Run | As shipped | Solved again from the shipped input |
|---|---|---|
| REF | 775,571 | 730,895 |
| CO2TAX | 600,590 | 513,337 |
| RETRG | 750,563 | 707,668 |

A shipped run has 44 result files and one that MUIOGO solves today has 36, so the number of files shows which
is which.

**Treat stored results as unverified.** When a comparison matters, solve every run in it again, so that all
numbers come from the same input and the same code. `muiogo-ai compare` reads what is on disk, and warns about
runs with no record of how they were made.
