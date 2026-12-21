<!-- GENERATED FILE - do not edit here.
     Source: docs/og-lessons/INDEX.md
     Regenerate: python scripts/sync_shared.py -->

# Lessons by situation

Find the features your country shares with others, then read those countries' cases. Each line
names a country file and the heading of the entry in it (search the file for the heading). The
cases record what happened and the numbers; the method they back is in the skill.

Contents
- Economy and data
- Public finance
- Households and demographics
- Running, tuning and validating
- Multi-industry

## Economy and data

**Large informal or self-employed sector**
- ETH: Capital share (gamma): triangulate the labour share for an informal economy
- ETH: Capital share (gamma): the live path clobbers the triangulated value
- ETH: Informality: the maturity ladder: graded household non-compliance ("Option A")
- IDN: Informality: the maturity ladder: a structural two-sector demo ("Option B")
- BRA: Capital share (gamma): split mixed income per industry first
- BRA: Informality: the maturity ladder: BRA is at "narrative only"
- ETH: Capital share: inefficiency counted once, side implications checked, published sources
- THA: Capital share: the informality adjustment used as a lever was a dead end

**Subsistence consumption, fast growth, thin credit markets**
- ETH: Preferences: a subsistence floor instead of a high sigma
- ETH: Patience: one discount factor to the long-run return when the state finances investment
- ETH: Patience: as much saving as the return evidence allows, judged on the first years
- ETH: A cross-country table value was a formula applied out of sample
- ETH: The poorest group's bequest weight broke a reform
- ETH: The poorest group's bequest weight: a workaround, not a calibration

**Investment financed by the state or state enterprises**
- ETH: An investment gap: decompose it with the financing identity before choosing a lever
- ETH: State enterprises' foreign loans sit in household wealth unless counted
- ETH: Investment gap: the data side of the financing identity
- ETH: zeta_K tuned to the stock can reverse the flow
- ETH: Patience: one discount factor to the long-run return when the state finances investment

**National accounts rebased, or ratios on a mixed GDP basis**
- PHL: GDP price basis: ratios to market-price GDP
- ETH: Capital stock on one GDP basis after a rebasing
- ETH: Capital stock at current national prices; public capital in nominal terms
- ZAF: Capital stock: a PPP stock with national-price depreciation

**Depreciation, productivity growth and patience: the core macro parameters**
- JPN: delta_annual: the US 0.05 was silently in force
- KOR: delta_annual: both sides of the ratio are private
- JPN: g_y_annual: measure productivity per hour, not per worker
- JPN: beta_annual: re-ask whether `beta` has room after each sourced change

**Data newer than the model's start year, or fiscal years that differ from calendar years**
- PHL: start_year: a start one year past the latest data
- PHL: r_gov base wedge: news stories mislabel fiscal years
- KOR: The data window: the last usable year is one before the last data year

**A high-denomination currency**
- KOR: Pensions: a high-denomination currency needs income in millions
- IDN: Warm-starting the steady state: the right factor seed cannot be entered as a parameter

**Starting from a sibling repo**
- KOR: De-siblinging a bootstrap copy: grep for the sibling and audit every inherited value
- KOR: De-siblinging a bootstrap copy: replace the sibling's example reform
- THA: De-siblinging: the sibling's solver seeds stalled the first steady state
- THA: De-siblinging: the inherited example reform changed nothing
- JPN: The mental model: anything you do not set stays American
- BRA: zeta_K: the 0.9 placeholder is still on main
- ZAF: B. Binding constraint from a calibration placeholder: upstream main still ships zeta_K 0.9 and tau_bq 0.2
- KOR: Discontinuities: triage a loosened RC_TPI by period
- PHL: Discontinuities: a loosened RC_TPI in the packaged JSON (also KOR)
- JPN: Calibrating an OG-Core country model: country tags are provenance, not scope
- ZAF: Calibrating an OG-Core country model: country tags are provenance

## Public finance

**Distressed or sub-investment-grade sovereign; negative real interest rates; financial repression**
- ZAF: world_int_rate_annual: say which rule you applied to a sub-investment-grade sovereign
- JPN: r_gov floor: a negative real sovereign rate was clipped to zero
- PHL: r_gov base wedge: the LMWW intercept over-predicts what the treasury pays (also ZAF)
- ZAF: r_gov base wedge: effective r_gov levels (also PHL)
- PHL: The government's rate from its own debt data, with no cross-country slope
- ZAF: g_y_annual: g_y consistent with the debt anchor
- ZAF: A hot interest-growth differential forces spending too low

**Large concessional or official external debt**
- ETH: External debt at its own interest rate
- ETH: The integration build with debt abroad, transfer shares by year and family transfers

**Large foreign-owned capital; payments abroad that matter**
- PHL: World interest rate: when foreign capital is paid it, the realised return on the same claims
- PHL: Payments abroad: the row follows the model option, and the data are nominal
- BRA: zeta_K: the 0.9 placeholder is still on main
- PHL: zeta_K: re-validate after a tax-side change
- PHL: Initial household wealth: measured wealth and the IIP foreign share cannot both hold

**Government holds large financial assets; net creditor country**
- KOR: Debt: a government that owns large financial assets
- KOR: Two traps when adding rows: a trade surplus with a positive NIIP
- KOR: world_int_rate_annual: the sign check fails at the data's own K/Y
- JPN: K_f gross vs net: calibrate to the gross IIP share and state the omitted portfolio
- KOR: K_f gross vs net: divide by private K/Y
- JPN: The mental model: `K_f/K` is first-tier, and gross vs net decides its sign

**A fiscal program or consolidation path to compare against**
- PHL: Transfers: WDI's "subsidies and other transfers" is not household cash
- JPN: alpha_T: cash transfers only
- PHL: Transition-path validation against the fiscal program: compare the baseline paths
- THA: Fiscal path: debt below the plan while the primary balance matches
- PHL: The alpha_G glide: a flat alpha_G pays debt far below target
- KOR: The alpha_G glide: a path from the transition, with pb from the debt path
- ZAF: Fiscal consistency: the budget must balance at the debt target (proven by TPI simulations)
- JPN: Validation priority: the near-term fiscal path caught a wrong `initial_debt_ratio`
- JPN: Pair the debt concept with the interest concept
- ETH: Government consumption: score against the measured series
- PHL: The budget identity: alpha_I belongs in it
- ZAF: The budget identity: alpha_I is a placeholder on OG-ZAF main
- ZAF: The budget identity: frame the residual honestly
- PHL: The budget identity: the residual is the consolidation gap
- JPN: The budget identity: pension outlays are a primary outlay
- PHL: The closure hand-over: the rule's first balance barely moves with the phase-in end point

**Taxes: progressive income tax, payroll, non-tax revenue, bequests**
- PHL: Payroll is additive on top of the ETR function
- PHL: Progressive-fit recipe: φ2 carries the effective-rate wedge (also ZAF)
- PHL: Progressive-fit recipe: revenue's response to φ2 is concave
- ZAF: Progressive-fit recipe (GS): tune φ2 to collections (also PHL)
- ZAF: Progressive-fit recipe (GS): a documented lift of φ0 above the statutory top rate
- ZAF: Progressive-fit recipe (HSV): HSV fit, before the GS switch
- PHL: Capturing non-tax and residual-tax revenue: leaving it out forces spending too low
- PHL: Capturing non-tax and residual-tax revenue: property-type taxes on the wealth tax
- PHL: Statutory-for-effective errors bias reforms: a CIT cut's effect doubled
- PHL: Standing check: the bequest tax at a statutory rate collected 17x actual estate revenue
- BRA: Standing check: the bequest tax: BRA ships a rate with no basis
- ETH: Standing check: the bequest tax: ETH ships 0
- IDN: Standing check: the bequest tax: IDN ships 0
- PHL: tau_bq tuned on the steady-state flow missed base-year collections
- PHL: Sourcing hierarchy: the OECD Revenue Statistics country note
- JPN: Audit each instrument's base, not just its yield

**Remittances or aid that matter**
- PHL: Remittances: a nominal growth rate in the g_RM slot
- PHL: Remittances: the cash-measure trap

## Households and demographics

**Demographic data: the country code, cached arrays, derived parameters**
- PHL: Demographics: one named UN country code
- BRA: Demographics: method and country_id: BRA uses a named constant
- ETH: Demographics: method and country_id: the wrong literal, twice
- IDN: Demographics: method and country_id: one named constant
- JPN: Cache the processed demographic arrays
- PHL: Derived parameters regenerate together

**Old or fast-ageing population**
- JPN: The data window sets the long-run growth rate
- JPN: g_n is a path; the steady state uses its terminal value
- JPN: Discontinuities: the frozen window and `fixper`
- JPN: Income-differentiated demographics: high-income countries are out of scope
- KOR: Discontinuities: both breaks are OG-Core bookkeeping, not economics
- KOR: Discontinuities: the two local fixes and what they did (run H)
- KOR: Initial household wealth: test an initial-wealth build on your country before adopting it
- KOR: Pensions: a young pension system needs two checks
- ETH: Transfer shares fixed over time overpaid the oldest

**Family support between generations; consumption by age**
- ETH: Consumption by age: the consumption adults carry, and the model's age convention

**Young, fast-growing population; initial wealth far from the steady state**
- PHL: Initial wealth: the released parameters, a data shape, and beta tuned to the first year
- PHL: Initial household wealth: the old default scale was a windfall
- ETH: Initial wealth distribution by a damped burn-in
- KOR: Initial household wealth: the default level matched the data by luck
- ETH: Starting wealth smooth across an age cutoff
- ETH: The freeze came too soon after a long data window
- PHL: Initial wealth: survey wealth by age, the attribution, and a smooth curve through the bands
- PHL: Initial household wealth: measured wealth and the IIP foreign share cannot both hold

**No wealth survey, or thin household balance sheets**
- PHL: Initial household wealth: balance-sheet ratios run low (also ZAF, ETH)
- ZAF: Initial household wealth: household balance-sheet wealth ratios (also PHL, ETH)
- ETH: Initial household wealth: the balance-sheet ratio and the capital-side number
- KOR: Moments most often tuned for but never scored: wealth by age
- ETH: Initial wealth distribution by a damped burn-in

**Earnings data: national transfer accounts, income shares**
- ETH: Earnings (the e ability matrix): ETH used the Gini tilt, then replaced it
- BRA: Earnings (the e ability matrix): BRA uses the Gini tilt
- IDN: Earnings (the e ability matrix): the Gini tilt to 38.3
- JPN: Earnings: the NTA age-shape half of the method
- KOR: Earnings (the e ability matrix): the NTA age-shape port
- PHL: Earnings: the single-scalar Gini tilt
- PHL: The NTA counts overseas workers' pay as labour income

**Hours and labour supply**
- PHL: Labour supply calibrated to hours per person by age
- PHL: The chi_n loop needs a warm start between solves
- JPN: Labour supply (chi_n): check total labour input against the US before borrowing
- ETH: Labour units: scale the earnings matrix, not productivity
- ETH: Hours by age: an extrapolated target double-counted the fall in pay
- ETH: A sourced value is not a tuning lever

**Pensions**
- PHL: Pensions: old-age benefits only, coverage by group, phase-in from life expectancy
- PHL: The income scale: mean_income_data was family income
- JPN: Pensions: validate against pension spending as a share of GDP
- THA: Pensions: a maturing scheme overpays today's retirees at the mature rate
- ETH: Pensions: the factor seed sits exactly at the validator cap
- IDN: Pensions: the factor seed is pinned at the validator cap
- PHL: A maturing pension scheme phased in by calendar year raised current pensions
- PHL: Pensions by birth cohort: coverage fitted to the data, spending an outcome
- PHL: Uniformed-service pensions as a transfer, at actual spending
- PHL: A pension scale fitted to a year with part-year raises

## Running, tuning and validating

**Runs outside the user's path**
- ETH: Leads come from installer copies too: hand-built probe paths produced invalid tuning rounds
- ETH: Running against an unreleased ogcore: ETH's main pins ogcore by commit
- KOR: Running against an unreleased ogcore: pin by commit, and check the build carries the PR
- PHL: Running against an unreleased ogcore: uv run --with-editable
- ETH: The integration build with debt abroad, transfer shares by year and family transfers
- ETH: Publishing while the repo pins an unreleased ogcore
- PHL: The multi-industry overlay was missing from the installed package
- PHL: The release smoke test imported the package but did not load the parameters
- KOR: Which world: skip it for a standalone installer run
- THA: "Which world": "skip it" read as "skip the preflight"
- OGC: A reform starts from its baseline

**Slow, stalled or failing solves**
- ETH: A stall and a slowdown from Dask's memory manager
- ETH: A timing gap was mostly run-to-run noise
- ETH: One model job at a time
- PHL: A fixed run time misled the diagnosis
- THA: Run time with the damped fallback
- KOR: C. Oscillation: Anderson stalls just above mindist_TPI
- THA: Class C: an Anderson stall that came with a debt overshoot
- PHL: Anderson's distance comes in waves
- PHL: B. Binding constraint from a calibration placeholder: zeta_K 0.9
- ZAF: B. Binding constraint from a calibration placeholder: upstream main still ships zeta_K 0.9 and tau_bq 0.2
- KOR: H. Cold-start seed failure: an inconsistent seed set, not a far one
- KOR: M. Unsolved start cohorts (households alive in the first year)
- THA: Class M: the start-cohort check was skipped
- OGC: A household solve stuck at a point that is not a root
- PHL: N. Slow transition from a straggler worker
- PHL: Initial-guess fragility: nearness is not solvability
- JPN: Triage an RC_error by where in time it happens
- JPN: Warm-starting the steady state
- IDN: Warm-starting the steady state: the right factor seed cannot be entered as a parameter
- KOR: The in-model tuning loop: warm-start every solve
- PHL: A one-off hang in a parallel transition: rerun before diagnosing
- PHL: Run engineering: why Anderson
- PHL: Run engineering: steady state through the client, and the two-phase driver
- JPN: Run engineering: why the steady state was slower through the client

**Tuning order and completeness**
- JPN: Tuning-loop order: sourced parameters first
- JPN: beta_annual: re-ask whether `beta` has room after each sourced change
- JPN: Finding every lever on a moment: the `K/Y` miss, the `beta` that failed, and the world rate
- JPN: Know the family traits: the "family trait" `K/Y` miss was an untuned `zeta_K`
- PHL: Know the family traits: model K/Y runs high
- JPN: Completeness: a dial moved to close a residual is a free parameter
- THA: Capital share: the informality adjustment used as a lever was a dead end
- JPN: Dashboard completeness: every tuned dial needs its own scored moment
- PHL: The in-model tuning loop: real solves are cheap
- ETH: zeta_K raises investment only through foreign ownership
- ETH: zeta_K tuned to the stock can reverse the flow
- ETH: Gaps ranked by importance before tuning
- ETH: The country's own record read before a diagnosis
- ETH: A matching path rested on OG-Core #801
- ETH: A planned fix checked statically, and a rerun stated before it is spent
- ETH: Compare return evidence with the return on capital to owners, not the portfolio return
- ETH: Exploring: one probe per idea, watch the run, one finished calibration
- ETH: Waiting on a run by a name pattern matched the waiting shell
- ZAF: The calibration's working files: plan, targets, tuning script, scorecard
- PHL: Settle the inputs: an input whose role changes is unsettled again
- PHL: Patience: the target was total investment while the budget set public investment

**Scenarios**
- ETH: War damage to infrastructure as a path of public-capital depreciation

**Validation and tests**
- ETH: The mental model: judge the joint steady state, fiscal rows first
- IDN: The mental model: judge the joint steady state against data
- ETH: The steady-state dashboard: a data-comparison table in macro.md
- IDN: The steady-state dashboard: a data-comparison table in macro.md
- JPN: Moments most often tuned for but never scored
- JPN: Moments most often tuned for but never scored: the solved labour share
- ETH: Fast value-pinning test: test_default_parameters.py
- ETH: Prevent doc/JSON drift with glue: the taxes chapter
- JPN: Completeness: score the first years, not only the steady state
- JPN: g_n is a path; the steady state uses its terminal value
- PHL: A steady-state age profile is not a cross-section
- JPN: Two traps when adding rows: NX is the trade balance, not the current account
- JPN: Consumption is a residual: decompose its gap, and compare like with like
- THA: Score consumption at producer prices
- ETH: Government consumption: score against the measured series
- PHL: Verify both tails of every path: the min-only debt check
- KOR: Two traps when adding rows: use the model's own K concept
- ETH: Consumption with a subsistence floor: score `C_i`, not `C`
- ETH: Docs numbers typed by hand went through six audits
- ETH: The calibration PR as a fit report
- PHL: Preparing the calibration PR: what the PHL #63 review asked for
- ZAF: Pre-empt the gamma_g question: gamma_g is zero
- ETH: Score a multi-industry run at prices
- ETH: Model numbers the repo's tooling cannot produce stay out of the docs
- ZAF: The calibration's working files: plan, targets, tuning script, scorecard
- PHL: Review passes before publishing: three found 5, 6 and 2 problems

## Multi-industry

Entries filed under og-multi-industry-calibration. `MSL` is the mini-SAM library, `OGC` OG-Core
itself, `GBR` OG-UK.

**Choosing a table, an old or rebased table, compilation changes**
- MSL: What the table is for: one input needs the supply chain
- MSL: Choosing the table: the ladder, a donor's purchase patterns, and the uniform floor
- MSL: Benchmark or publisher's update: a rolled-forward table carries the benchmark's structure
- MSL: Bringing an old table to current totals: what the update recovers, and what it needs
- BRA: Choosing the table: a research SAM misplaced mining
- PHL: A research SAM counted product taxes twice; the coupling tool read an old SAM
- ZAF: Two vintages compiled differently: household electricity 0.04% to 2.7%
- ZAF: Finding the data: SAM vintage checked against the national accounts
- ETH: Checking the table: a rebasing moved investment from 20 to 35% of GDP
- ETH: Benchmark or update: the 2022 SAM carries the 2010/11 structure
- ETH: Checking the table: a rebasing moves industries by multiples
- ETH: Official totals: the rebased electricity and water total
- ETH: Rebalancing to the rebased accounts: signs, prior, consistent targets, fixed cells
- ETH: Fixed cells in a cross-entropy rebalance move other cells
- PHL: Checking the table: the 2018 SAM's household zeros and electricity column

**Reading the table and mapping its codes**
- MSL: Reading the table: totals, labels and tax accounts
- ETH: Reading the table: margins on imported goods, and rebuilding value added
- PHL: Reading the table: the purchasers'-price trace overshot value added by 8%
- PHL: Concordances: unchecked mappings ship silently wrong
- ZAF: Concordances: misspelled codes drop out of every sum (also PHL)
- ETH: Read the source table's notes before mapping items

**Choosing industries and goods; which industry goes last**
- PHL: An activity listed twice in PROD_DICT
- MSL: One worked set: the OG-CLEWS industries and goods
- ZAF: Defining industries and goods: utility industries (also PHL, BRA)
- PHL: Defining industries and goods: what rides along in a utility split
- BRA: Defining industries and goods: what rides along in the utility split
- ZAF: Defining industries and goods: goods (also PHL, BRA)
- PHL: Defining industries and goods: five household goods
- BRA: Defining industries and goods: I=7 with electricity, water and fuels separate
- BRA: Defining industries and goods: real estate folded in, M=10 to M=9
- ZAF: Water and waste: waste carries most of the workforce
- ZAF: Fuels: the energy good left refined petroleum out
- ETH: Household energy and housing in household spending
- ETH: Household fuels without a survey split
- IDN: An informal industry as an illustration
- ETH: Which industry goes last: construction supplies investment
- ETH: Which industry goes last: an export-driven industry stays undersized
- ETH: Mining grouped with manufacturing: no demand to size an export industry
- ETH: Exports by industry from current trade data
- ZAF: Which industry goes last: manufacturing last inflated manufacturing
- PHL: Which industry goes last: the static check favoured services, not construction
- PHL: Which industry goes last: a code reading in place of the electricity runs
- PHL: The wage at the world rate ties foreign capital to one industry
- PHL: Industry order with foreign capital on

**Budget shares, imports and io_matrix**
- ETH: Budget shares: home consumption is 17% of household spending
- PHL: Budget shares: the builder reads commodity rows only
- MSL: Imports: the proportional assumption at every round
- ZAF: Imports: imported intermediates traced as domestic
- PHL: One import share for every consumption good
- PHL: Service exports traced as imported; a rebalance grew one import item freely
- PHL: Household electricity VAT spread over every buyer
- MSL: io_matrix: how deep the supply chain must go
- PHL: Finding the data: check the make matrix; ZAF: Finding the data: make-matrix structure (also PHL)
- PHL: io_matrix: trace household energy through the Leontief inverse
- ZAF: io_matrix: traced household energy goes to electricity (also PHL)
- BRA: io_matrix: tracing moved food off manufacturing

**Capital shares, employment and productivity; a large informal or self-employed sector**
- BRA: gamma_m: the mixed-income split, phi = 0.428
- PHL: Capital shares (gamma): a per-activity build from the single model's own pieces
- PHL: Crop labour in the 2023 SAM was hired labour only
- PHL: Capital shares (gamma): the uniform rescale against the per-activity build, by industry
- PHL: gamma_m: the rescale target lands exactly
- PHL: gamma_m: a high share needed its column checked (formerly "below 0.9 solve fine")
- ETH: Capital shares (gamma): a uniform rescale goes negative
- ETH: Capital shares (gamma): rung 2 needs a high cap and a floor
- ETH: The capital-share scale goes stale when the single model moves
- ETH: Productivity (Z): income-based K and L against headcounts
- ETH: Productivity at the long-run solution mispriced the base year and flattered the fit
- ETH: Productivity level: the public stock in Z, no normalisation
- ETH: The capital-share level at the table's mix when the target is the data
- ETH: The capital-share mean at the model's own mix
- ETH: Capital shares (gamma): the SAM books self-employment differently by industry
- PHL: Capital shares (gamma): the SAM books self-employment differently by industry (also ETH)
- BRA: gamma_m: rescale target taken from the table, not the single model
- ZAF: Employment: coverage that differs from the concordance
- ZAF: Finding the data: employment survey year
- BRA: Employment: the table's occupations row
- ZAF: Z units: the residual depended on the units of K and L
- PHL: Z_m: thousands to persons reversed the ranking
- PHL: Z_m: spot-check the ranking
- BRA: Z_m: spot-check the ranking
- ZAF: Z_m: capital-output ratio from PWT (also PHL, BRA)
- PHL: Z_m: the capital-output ratio and survey capital stocks
- BRA: Z_m: capital-output ratio from PWT
- GBR: Productivity (Z): a unit-free residual, pinned by a test
- GBR: Capital by industry: net capital stocks from the national accounts
- BRA: Z_m: K_m allocated by all mixed income while gamma takes only phi

**Taxes, public capital and parameters by industry**
- BRA: Tax rates by industry and good: per-good tau_c from the use table
- BRA: Tax rates by industry and good: the base CIT factors discount twice
- BRA: Public capital: BRA sets it in the overlay from IMF PIMA
- OGC: Public capital: gamma, gamma_g and epsilon are not broadcast across industries
- GBR: What the table does not identify: epsilon by industry from published elasticities
- ETH: Subsistence by good: a food-cost floor goes on food
- ETH: Taxes by good: additive shift to the base's tau_c
- PHL: Taxes: flat rates, low household product taxes, and an implausible activity-tax row

**Electricity and coupling with CLEWs**
- PHL: Why the electricity cells matter: the cost push carries the coupled effect, and the table's vintage nearly doubled it
- MSL: Electricity as its own industry: which tables isolate it
- MSL: Checking the electricity inputs: surveys, same-year tables, carrying forward
- PHL: Checking the electricity inputs: the business survey as referee, and tariffs as the wrong price
- IDN: Checking the electricity inputs: the survey, the tables, and own generation
- ETH: The electricity industry's own column and row
- ETH: Electricity level: the 2022 SAM's row is about five times utility sales
- ETH: Electricity sold to data miners
- MSL: Households' electricity: the energy balance helps where tables come from surveys
- PHL: Households' electricity: implied prices in the two SAMs
- PHL: Electricity as its own industry: the coupling reads the installed branch's mapping and SAM
- ETH: Households' electricity: the electricity good's electricity content
- MSL: Reporting a range for the electricity inputs
- PHL: What else coupling depends on: CLEWs household demand matches the energy balance

**Packaging the overlay and agreeing with a single model**
- ETH: The target is the country's data, not the single model
- PHL: Packaging: the overlay carried solver settings that differed from the base
- ZAF: Packaging: overlay values that repeat or override the base
- IDN: Packaging: a self-contained multi file drifted from the base
- PHL: Packaging: docs quoting an older build, and two branches holding parts of the calibration
- PHL: The multi-industry overlay was missing from the installed package
- PHL: The steady-state dashboard kept single-industry accounting; growth at current prices
- PHL: How OG-Core treats industries: the composite-price units constant
- ETH: Goods units that remove the composite price's constant
- PHL: The chi units conversion: before and after
- PHL: The chi conversion: 31 of 80 ages at the chi_n cap
- PHL: Scaling chi_n into the multi-industry overlay passed OG-Core's cap
- ETH: Preference conversion: about half the ages clip at the chi_n cap
- ETH: The bequest valued in the numeraire
- ETH: Equivalence test: one tau_c for every good
- OGC: The preference conversion: the identical-industry placebo
- PHL: The productivity level: the convention already matched factor
- ZAF: The Z level: a common Z multiplier aligns factor
- ZAF: The productivity level: a common rescale is not price-neutral

**Solving and validating a multi-industry model**
- PHL: Reaching the steady state: wide relative prices defeat a cold solve
- BRA: Reaching the steady state: prices span 0.13–2.09, so continuation
- PHL: Solving: a typed anchor went stale; the anchor starts from the shipped seed
- OGC: The TPI starting path uses the aggregates with the last industry's factor shares
- PHL: Solver settings: Anderson with nu 0.2 on a stiff transition
- PHL: Solving: a converged steady state tripped the resource-constraint check
- BRA: Checking the solved model: labour allocation vs the table, correlation 0.86
- PHL: Checking the solved model: run the same reform in both examples
- PHL: Validation: the coupled baseline reproduces the calibration's
- PHL: Validation: never solved on record, and a verdict per use
- BRA: Tests worth having: nothing tests the continuation solve or the calibrated steady state
