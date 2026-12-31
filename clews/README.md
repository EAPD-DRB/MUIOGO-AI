# Countries with an energy model

What the installer reads to install a country's CLEWs case (`--country`, `--clews`, `--case`):

- `clews-repos.json`: the repositories that publish cases.
- `countries/<ISO3>.json`: for each country, the one case to install, where its archive is, its checksum file,
  and the economy model that goes with it.

The installer downloads that case, checks it against the published checksum, and gives it to MUIOGO the way
"Restore" on MUIOGO's page does. **To move a country to a newer case, change its file here.**

MUIOGO's own page for installing CLEWs countries (`muiogo-ai clews ...`) does not read these files. It reads
the country's repository and offers every version in it.

The three-letter country code joins everything: `--country PHL` finds `OG-PHL` in OG-Core's list and
`countries/PHL.json` here.
