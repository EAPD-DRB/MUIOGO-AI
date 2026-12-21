<!-- GENERATED FILE - do not edit here.
     Source: skills/shared/og-run-rules.md
     Regenerate: python scripts/sync_shared.py
     A local copy exists so this skill works when its directory is
     installed on its own, in Claude or in Codex. -->

# Running an OG model

Run the model the way its users do, so that every result can be reproduced and compared. If the
environment you work in has its own instructions on where models are installed and how to run
them (a project `AGENTS.md`, or a workspace skill such as MUIOGO-AI's muiogo-workspace), follow
them first; these rules still hold inside them.

**Read before you run or claim.** OG-Core is deterministic given the same inputs and build; timing
is not. When a number surprises you, read the code that produced it in your build before running
anything or guessing. Before saying that a run, file or result exists or does not, search the
install and run folders and the earlier record of the work. After a compaction, re-read a reference
before acting on a rule from it. Where these skills name a function, parameter or log line, your
build is the authority: check it there.

- **Install** each model with OG-Core's installer, as `scripts/QUICK_INSTALL.md` in OG-Core
  describes (or with an installer that runs it, such as MUIOGO-AI's), one fresh copy per commit.
  A branch, fork or local clone installs the same way (`--repo-url <URL> --branch <branch>`); an
  unreleased ogcore goes in through a branch of the country repo that pins it.
- **Run from that copy's own environment,** one of two ways. For the repo's own results (testing a
  code change, a bug, a calibration): its example script unchanged (the run script in `examples/`),
  the check before a run with `--strict`; calibration tuning uses the repo's own tuning script, and
  tests run with the repo's own test command. For a scenario of your own: a script made from the
  example, with its own output folder and a record of what made the results (og-run, "Your own
  scenarios").
- **Results come only from these runs.** A run made any other way cannot be reproduced or compared,
  so its numbers do not count, as evidence of a failure or of a fix. To investigate, read the saved
  output (`OUTPUT_BASELINE`, `OUTPUT_REFORM`, the log) with the installed package's functions.
- **A reform starts from its baseline.** OG-Core reads the baseline's saved output
  (`baseline_dir`): the reform's steady state starts from the baseline's solution
  (`reform_use_baseline_solution`, on by default), and its transition starts from the baseline's
  first-year government debt, public capital and household wealth, so a reform's own
  `initial_debt_ratio` and `initial_Kg_ratio` are not used. Run a reform against a baseline from the
  same code and calibration, rerun it after any baseline rerun, and change starting conditions in
  the baseline. Check: the reform's first-year `D`, `K_g` and `B` equal the baseline's.
- **Judge run time against an earlier run** of the same model on the same machine and ogcore. With
  nothing to compare: the steady state takes seconds to a few minutes and the transition most of the
  time, with all cores busy, and a multi-industry model takes several times as long as a
  single-industry one. Much slower than its comparison means something is wrong
  (og-solver-diagnosis).
- **Solver settings live in the packaged parameters:** Anderson (`TPI_outer_method = "anderson"`)
  with `nu` 0.2 or lower. Check whether the example goes online (some call
  `Calibration(p, update_from_api=True)` when connected, which can overwrite curated values); run
  both sides of a comparison the same way and say which.
- **One model job on the machine at a time,** tests included: before launching, check that no other
  solve, test suite or heavy job is running (`uptime`, `ps`). Shared cores slow every job, make
  timings meaningless and can look like a stall.
- **Another runner gets the same setup.** A tool that runs OG-Core other than through the example
  (MUIOGO, a coupling tool, a script) must build what the example builds: compare the parameters it
  passes with the packaged JSON, and check that it starts from the country's warm start where the
  repo has one and sets up Dask as the example does.
- **Record with every result** the repo, branch and commit, the ogcore version, the script, any
  parameter changed and whether it ran online.
- **Before a rerun after a small change,** state the effect you expect from the numbers that moved;
  often it shows the run is not needed.
- **Wait on a run by its process id,** recorded at launch (`echo $! > run.pid`, then poll with
  `kill -0`; on Windows `Get-Process -Id <pid>`), not by a name pattern: `pgrep -f <script>` can
  match the waiting shell's own command line and never end.

When it is tempting to step off this path:

| Situation | What to do |
|---|---|
| A quick check | Run the example's steady state, or the repo's tuning script, from the installed copy |
| A run fails or looks wrong | Read its saved output and log; og-solver-diagnosis |
| Testing a code change | Commit it on a branch, install that branch, run the example there |
| The environment has drifted from the lockfile | Re-run the installer into a new folder |
| The task seems to need a different setting or script | Ask the person you are working with, and report exactly what differed |

Installing and troubleshooting: og-run. A solve that fails or looks wrong: og-solver-diagnosis.
