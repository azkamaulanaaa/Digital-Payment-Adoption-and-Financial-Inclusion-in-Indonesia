# Digital Payment Adoption and Financial Inclusion in Indonesia

## Research overview

Ten reported QRIS snapshots (December 2023 to Q3 2026) and four transaction indicators from Bank Indonesia support a descriptive assessment of payment adoption and activity.

## Data sources and dictionary

The [source register](Data/Source%20Register.csv) identifies the sources and records their provenance. The evidence files contain selected extracts, not full provider datasets. `NA` denotes an unavailable value; zero retains its numeric meaning.

### [QRIS Snapshots.csv](Data/Raw/QRIS%20Snapshots.csv)

10 records.

| Field | Definition |
|---|---|
| period | Published reference period |
| period basis | Reference basis as reported |
| users million | Users in millions |
| merchants million | Merchants in millions |
| source id | Source identifier |

### [QRIS Transaction Evidence.csv](Data/Raw/QRIS%20Transaction%20Evidence.csv)

4 records.

| Field | Definition |
|---|---|
| period | Published reference period |
| metric | Reported indicator |
| value | Reported numeric value |
| unit | Reported unit |
| source id | Source identifier |

## Analytical methodology

Compare reported user and merchant counts at the endpoints; calculate percentage changes and the implied H1 2026 transaction value using IDR trillions divided by billions of transactions, multiplied by 1,000. Repeat the endpoint comparison across observed starting periods.

## Replication

Run from the repository root with R 4.2 or later. The analysis uses base R and reads the included data without network requests.

```sh
Rscript "Run Analysis.R"
```

The script checks source identifiers and data structure, writes processed extracts, and generates tables, figures, and session information. [Arithmetic Check.csv](Results/Tables/Arithmetic%20Check.csv) records direct calculations and counts separately from R-generated output. R execution is not independently verified in this release.

## Research limitations

The snapshots are irregularly spaced and participation counts do not establish individual usage, welfare or causal changes in financial inclusion.

## Attribution and reuse

See [CITATION.cff](CITATION.cff) for repository citation metadata and [References.bib](References.bib) for the manuscript bibliography and additional evidence sources. Research materials were developed with AI-assisted drafting and coding. Third-party data and source materials remain subject to their original terms. This package does not grant a new license; any existing repository license applies according to its stated scope.
