# Tracing where a calibrated value came from

Use this when someone asks where a number comes from, whether a value is still right, or before
re-calibrating a parameter of unclear origin. The rest of this skill sets values; this file is about
finding where existing ones came from.

Contents
- What a traced value is
- Classify the value first
- Following the chain
- Lineage traps
- Recording the chain

## What a traced value is

**Principle.** A value is traced when every link from the shipped number back to its source is
known and checked: the code or file that writes it, any intermediate file and what produced it, and
the source itself (an official series with its identifier and vintage, an official file with its
URL and vintage, a paper's published coefficients, or "underived placeholder", said plainly). Many
values in the country repos were derived in standalone notebooks and hard-coded with no trace back;
where a survey of which notebook derives which parameter exists (Model-tools keeps one in `docs/`),
it is a lead to re-verify, not a record.

**Check.** Each link names a file, function or document someone else can open, and the arithmetic
from the last link reproduces the shipped value.

## Classify the value first

The same parameter can be traceable in different ways in different repos:

1. **Recomputed live:** code queries an API under `update_from_api=True`. The provenance is what the
   API returned on the last calibration date: the endpoint, the series identifier and the date the
   JSON's history implies (`git log -p -S <value> -- <json>`). Vintages of one series drift.
2. **Frozen, with a derivation function:** a documented function re-derives the value and the JSON
   is its output. An exact match closes the link; a mismatch is a finding, not rounding.
3. **Frozen, with a comment or nothing:** the value sits in the JSON with at best a citation. Most
   tracing work is here, and so are undocumented placeholders.

## Following the chain

**Examples**, the routes that have worked:
- Search for the exact shipped float as text (JSON arrays put each value on its own line, so search
  the bare number, not `"key": [...]`). The same float in two country repos means a
  country-independent constant (a paper's regression, a copied default), which changes where to
  look.
- Walk the value's history in the JSON; it is often the quickest guide:

  ```bash
  for c in $(git log --format=%h -- <path/to/params.json>); do
    echo "$c $(git show $c:<path/to/params.json> | python3 -c 'import json,sys; print(json.load(sys.stdin).get("<param>"))')"
  done
  ```
- Find the writer in the repo first (the modules and scripts that assemble the parameters, and
  whether the live path can overwrite the value), then outward: notebooks, archived scripts, R or
  Stata pipelines. Where the repo's code has since moved to a live source, follow its writer before
  an older notebook chain.
- Treat intermediate files as links, not sources: find what wrote each one. A manual download whose
  URL sits only in a notebook comment, or a file with no known producer, is recorded as exactly
  that.

## Lineage traps

**Warnings.**
- **Silent fallbacks.** The demographics path can fall back from the UN API to the
  EAPD-DRB/Population-Data mirror; the source of a given vintage may then be the mirror. Read the
  code for fallbacks rather than assuming.
- **Copies of the calibration.** Scratch folders can hold modified copies of
  `og*_default_parameters.json`. Confirm by path that you are tracing the repo's own file.
- **Vintages.** API revisions and GDP rebasing move ratios with no real change; record the vintage
  with the value (the Gini concept: households-demographics.md; the GDP basis:
  validation-dashboard.md).
- **Series that stopped reporting.** A "latest available year" fallback can return a value many
  years old, or a zero-filled one. Check that the series has data near the target year.
- **Concept.** Record whether the series measures what the model needs (for `alpha_T`, cash
  transfers to households only; macro-open-economy.md).
- **Secrets.** Notebooks in the chain can hold live API tokens in cells or token files. Do not
  quote, copy or commit them; flag them for rotation.

**Check.** The record names the vintage, the concept and any fallback the code can take.

## Recording the chain

Write the chain into the repo you traced (its parameter docs or the derivation's docstring), not
into the notebooks. Per parameter:

```
<param> = <value>  [recomputed live | frozen, derived | frozen]
  <- <writer in the repo: file/function, or "hand-set in JSON">
  <- <notebook or script, and the cell or section that derived it>    (if any)
  <- <intermediate file and what produced it>                         (if any)
  <- SOURCE: <institution, API or paper; series identifier; URL; vintage or access date>
  verified: <arithmetic reproduced / value re-fetched / not verifiable, and why>
```

Numbers quoted in docs are best read from the JSON (validation-dashboard.md, keeping numbers in
docs true to the run). A trace that ends without a source is recorded as
`PLACEHOLDER — undocumented, needs recalibration`. Re-verifying a chain by solving is a separate
model run.
