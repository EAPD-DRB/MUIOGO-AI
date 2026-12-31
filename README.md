# MUIOGO-AI

Run energy, land, water and economy models of a country, one at a time or together, by asking an AI
assistant or by typing short commands. MUIOGO-AI installs [MUIOGO](https://github.com/EAPD-DRB/MUIOGO)
(the UN DESA modelling app for CLEWs and OG-Core), the country models, and the link that joins the two,
and it gives the assistant the skills to use them.

Works on macOS, Linux and Windows.

## Install (about 15 minutes)

Open a terminal, paste one line, press Enter. Nothing to set up first and no administrator
rights: it gets git if the computer has none, downloads MUIOGO-AI into your home folder,
asks two questions (where to install: press Enter for your home folder; which countries: it
shows a table of what exists for each, press Enter for the Philippines), installs MUIOGO, the
countries' economy and energy models and the OG-CLEWS link, then checks it all works.

**Open a terminal:**
- **Windows:** press the Windows key, type `PowerShell`, press Enter.
- **macOS:** press Cmd+Space, type `Terminal`, press Enter.
- **Linux:** open your terminal application.

**Windows:**

```powershell
irm https://raw.githubusercontent.com/EAPD-DRB/MUIOGO-AI/main/scripts/get.ps1 | iex
```

**macOS or Linux:**

```bash
curl -fsSL https://raw.githubusercontent.com/EAPD-DRB/MUIOGO-AI/main/scripts/get.sh | sh
```

On a Mac without developer tools, macOS opens a window offering to install them (they include
git): click Install, and the line carries on by itself. On Linux without git, it tells you the
one command to install it.

For other countries, add them at the end. Windows:
`& ([scriptblock]::Create((irm https://raw.githubusercontent.com/EAPD-DRB/MUIOGO-AI/main/scripts/get.ps1))) --country PHL,ETH`;
macOS or Linux: `curl -fsSL .../get.sh | sh -s -- --country PHL,ETH`.

Pasting the same line again later updates MUIOGO-AI and MUIOGO and checks the installation: finished
parts are skipped, missing or broken ones fixed.

### If the one line does not work: the same thing by hand

#### 1. Get git (once)

| macOS | Windows | Linux (Debian/Ubuntu) |
|---|---|---|
| `xcode-select --install` | `winget install --id Git.Git -e`, then close PowerShell and open a new one | `sudo apt install git` |

#### 2. Get MUIOGO-AI

Go to your home folder, download MUIOGO-AI there and go into it (starting in the home folder
matters on Windows, where a terminal can open in a protected system folder):

```bash
cd ~
```

```bash
git clone https://github.com/EAPD-DRB/MUIOGO-AI.git
```

```bash
cd MUIOGO-AI
```

If the clone says **"destination path 'MUIOGO-AI' already exists"**, you already have a copy:
run `cd MUIOGO-AI` and then `git pull` to bring it up to date.

#### 3. Install

macOS or Linux:

```bash
./scripts/install.sh --country PHL
```

Windows:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 --country PHL
```

This installs MUIOGO, the Philippines (its OG economy model and its CLEWs energy model) and
the OG-CLEWS link, and checks that everything works before finishing. Without `--country` it
shows the table of countries and asks (Enter means the Philippines).

`--country` takes one or more three-letter codes (`--country PHL,ETH`) and installs whatever
exists for each: its OG economy model, its CLEWs energy model, or both. A country with only an
economy model can run OG on its own; coupling needs both. To see which countries are covered and
which can be coupled, without installing anything:

```bash
./scripts/install.sh --list
```

(Windows: `powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 --list`.) To see every
step of an installation in detail, add `--verbose`. You
don't need Python or anything else beforehand: if the computer has no Python, the installer
gets one.

It first asks where everything should live. Press Enter to accept the suggested folder
(`muiogoai` in your home folder) or type another. The location is permanent, so pick one
outside any git checkout and with a few gigabytes free. (Scripted runs pass `--dest`.) On
Windows, MUIOGO's own installer may open a browser tab near the end; you can close it.

It finishes with **"MUIOGO-AI is installed and verified"**. If a step fails, it says which
and why; running the same command again is safe and picks up where it stopped.

There is one installation per machine. Running the installer again repairs or completes it;
to start over, run the uninstaller first (`./scripts/uninstall.sh`, or on Windows
`powershell -ExecutionPolicy Bypass -File .\scripts\uninstall.ps1`). It moves everything
aside and deletes nothing. The installation is self-contained: it never touches, and is never
affected by, MUIOGO or OG model checkouts you keep for your own work.

At the end it offers to install the modelling skills for use outside this repository. You can
say no and do it later (see below).

## Use it

Open the `MUIOGO-AI` folder in Claude Code or Codex (`cd ~/MUIOGO-AI`, then `claude` or `codex`) and say
what you want in plain language. The skills are already active there:

> Can the Philippine energy and economy models run together?

> What does the coal phase-out do to GDP and to what households pay? Show me the results.

> Assess the calibration of this CLEWs model.

[docs/USING_THE_SKILLS.md](docs/USING_THE_SKILLS.md) has worked examples with the exact prompts, and
[SKILLS.md](SKILLS.md) lists every skill. To use the skills in your other projects too, run
`./scripts/install-skills.sh` (Windows: `powershell -ExecutionPolicy Bypass -File .\scripts\install-skills.ps1`)
and restart your assistant.

The assistant uses the `muiogo-ai` command, and so can you. It works from any folder:

```bash
muiogo-ai status
```

`muiogo-ai --help` lists everything it can do.

## Run the energy and economy models together

This follows a policy through both models: what the plan does to the economy, and what the changed
economy does to the plan, until the two agree. The example is the Philippine coal phase-out.

1. **Start MUIOGO and solve the energy model**, without the policy and with it:

   ```bash
   muiogo-ai serve --detach
   ```

   ```bash
   muiogo-ai batch --case Philippines_v36 --runs BASE_V36_POWER_GAS_HISTORY,COAL_PHASEOUT_V36_POWER_GAS_HISTORY
   ```

2. **Solve the economy model** with several industries, on MUIOGO's OG-Core page or with the model's own
   example (on Windows, `.venv\Scripts\python.exe`):

   ```bash
   cd ~/muiogoai/og-models/OG-PHL
   ```

   ```bash
   .venv/bin/python examples/run_og_phl_multi_industry.py
   ```

3. **Check that the two can run together.** This takes seconds and solves nothing. It writes a page that
   shows what works, what does not, and what to do next:

   ```bash
   muiogo-ai link preflight --case Philippines_v36 --base BASE_V36_POWER_GAS_HISTORY --policy COAL_PHASEOUT_V36_POWER_GAS_HISTORY
   ```

4. **Connect them**, once for a country. This makes a copy of the energy case that fits the economy model;
   your own case does not change:

   ```bash
   muiogo-ai link connect --case Philippines_v36 --base BASE_V36_POWER_GAS_HISTORY --policies COAL_PHASEOUT_V36_POWER_GAS_HISTORY
   ```

5. **Run the policy in both.** Add `--dry-run` to first see what the plan changes and costs:

   ```bash
   muiogo-ai link simulate --case Philippines_v36_linked --clews COAL_PHASEOUT_V36_POWER_GAS_HISTORY_LINKED
   ```

6. **See the results**: figures and tables of one scenario, or several side by side:

   ```bash
   muiogo-ai link results COAL_PHASEOUT_V36_POWER_GAS_HISTORY
   ```

   ```bash
   muiogo-ai link scenarios
   ```

Coupling needs an economy model in which electricity is its own industry. `muiogo-ai link models` says
which of yours have one. What the link does, and its limits, is in `oglink/README.md` in the MUIOGO folder.

## Open MUIOGO in the browser

```bash
muiogo-ai serve --detach
```

Then open [http://127.0.0.1:5102](http://127.0.0.1:5102). It keeps running after you close the terminal.
To stop it:

```bash
muiogo-ai stop
```

## Update

**MUIOGO-AI and MUIOGO:** stop MUIOGO, then paste the install line again.

**A country's economy model:** on MUIOGO's **OG-Core** page, click the refresh icon on the model's card
("Check for updates"), then **Update** if there is a newer version. To update all of them at once, stop
MUIOGO and run this from the `MUIOGO-AI` folder:

```bash
./scripts/install.sh --update
```

(Windows: `powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 --update`.) Models with local
changes are left alone and reported.

## If something goes wrong

- **"destination path 'MUIOGO-AI' already exists and is not an empty
  directory"** — the folder is already there, usually because the clone was run
  twice. Nothing is wrong. Check what it is:

  ```bash
  git -C MUIOGO-AI remote -v
  ```

  If that prints `EAPD-DRB/MUIOGO-AI`, it is the right thing — carry on with
  `cd MUIOGO-AI && git pull` and then the installer. If it prints something
  else, or nothing at all, move it out of the way (don't delete it — it may be
  someone's work) and clone again:

  ```bash
  mv MUIOGO-AI MUIOGO-AI.old
  ```
- **"port … is already in use"** during an installation — if MUIOGO is running, stop it first with
  `muiogo-ai stop`. If another program uses the port, add `--port 5112` to the command.
- **"no MUIOGO server is answering"** — start it: `muiogo-ai serve --detach`.
- **"command not found: muiogo-ai"** — open a new terminal. If it is still not found, use its full path:
  `~/.local/bin/muiogo-ai`.
- Still stuck? The installer writes logs into the install directory
  (`~/muiogoai` unless you chose another) — share the newest `.log` file when
  asking for help.

## Uninstall

```bash
./scripts/uninstall.sh
```

It stops the server and **moves** the installation aside
(`~/muiogoai` becomes `~/muiogoai.removed-<timestamp>`, with the launcher and
world record tucked inside) — nothing is deleted. Check the moved folder,
then delete it yourself when you are sure. Your own model checkouts, the
shared registry, and any `muiogo` command you installed yourself are never
touched.

## Install each part yourself

The installer runs each project's own installer. To do it by hand instead:

1. **MUIOGO**, with the OG-CLEWS link in its `oglink/` folder: follow the
   [MUIOGO README](https://github.com/EAPD-DRB/MUIOGO#installation).
2. **An economy model**: on MUIOGO's OG-Core page, or with OG-Core's installer:

   ```bash
   curl -fsSL https://raw.githubusercontent.com/PSLmodels/OG-Core/master/scripts/install.sh -o og-install.sh
   bash og-install.sh --repo og-phl --dest ~/.muiogo/og-models --yes
   ```

3. **An energy model**: on MUIOGO's page for installing CLEWs countries (Home, then the download button).

## For contributors

- `.agents/skills/` has the skills (`.claude/skills/` holds an identical copy), `client/` the `muiogo-ai`
  command, `scripts/` the installer, `clews/` the list of countries with an energy model, `docs/` the
  notes, `experiments/` the studies.
- [docs/HOW_IT_WORKS.md](docs/HOW_IT_WORKS.md) says how the parts and the installer fit together.
- One hard rule: talk to MUIOGO through its web addresses only, never import its code.

## License

Apache License 2.0 (`LICENSE`), same as MUIOGO.
