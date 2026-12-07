<!-- GENERATED FILE - do not edit here.
     Source: docs/og-lessons/GBR.md
     Regenerate: python scripts/sync_shared.py -->

# United Kingdom (GBR): lessons behind the OG skills

What happened behind lessons in the OG skills that come from OG-UK (PSLmodels/OG-UK). The skills
teach the method; these are one country's choices, kept here so the skills stay general. They
record what was true when written; check the repo before relying on any of them.

Where the links point: PSLmodels/OG-UK `main` at 29f0992 (read 2026-11-26), file
`oguk/industry_params.py` and its test `oguk/tests/test_industry_params.py`.

Contents (by the skill file each entry backs; search a file for its `###` headings)
- og-multi-industry-calibration/references/inputs.md

## og-multi-industry-calibration/references/inputs.md

### Productivity (Z): a unit-free residual, pinned by a test

- **Lesson:** (inputs.md, Capital by industry and productivity, Units) with `gamma` differing by
  industry the residual depends on the units of K and L; shares of each aggregate are scale-free;
  test the invariance.
- **What happened:** `_sector_tfp` converts K and L to shares of their own aggregates before the
  aggregator (Cobb-Douglas or CES), so `Z` does not depend on whether they are in pounds or
  thousands of jobs, then normalises the value-added-weighted mean of `Z` to 1 (not the last
  industry). `test_sector_tfp_is_unit_invariant` rescales K and L and checks `Z` is unchanged.
- **Evidence:** `oguk/industry_params.py` (`_sector_tfp`) and
  `oguk/tests/test_industry_params.py` at 29f0992.
- **When:** read 2026-11-26.

### Capital by industry: net capital stocks from the national accounts

- **Lesson:** (inputs.md, Capital by industry and productivity, Examples) where the national
  accounts publish net capital stocks by industry, use them.
- **What happened:** OG-UK takes ONS "Capital stocks and fixed capital consumption" (net capital
  stock at current replacement cost by SIC 2007 section, 2022), workforce jobs by industry (JOBS02)
  and value added from the Blue Book. Its capital shares are ONS income-approach shares shrunk
  toward the UK mean (about 0.35) for solver stability.
- **Evidence:** `oguk/industry_params.py` docstring and constants at 29f0992.
- **When:** read 2026-11-26.

### What the table does not identify: epsilon by industry from published elasticities

- **Lesson:** (inputs.md, What the table does not identify) `epsilon` is 1 unless the country has
  estimates by industry.
- **What happened:** OG-UK sets `epsilon` by industry from the literature (Chirinko 2008; Knoblach
  et al. 2020): energy 0.5, construction 0.7, trade and transport 1.0, information and finance 1.2,
  real estate 0.4, business services 1.3, public and other 0.9, manufacturing 0.8.
- **Evidence:** `_EPSILON` in `oguk/industry_params.py` at 29f0992.
- **When:** read 2026-11-26.
