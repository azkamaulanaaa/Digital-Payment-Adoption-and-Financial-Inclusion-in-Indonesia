# Digital Payment Adoption and Financial Inclusion in Indonesia

Ten reported QRIS snapshots (December 2023 to Q3 2026) and four transaction indicators from Bank Indonesia support a descriptive assessment of payment adoption and activity.

## Working paper

[Read the working paper](Working%20Paper.pdf).

## Research materials

| Resource | Description |
|---|---|
| [Research Documentation](Research%20Documentation.md) | Sources, variable definitions, methods and limitations |
| [Data](Data/Raw/) | Included evidence extracts |
| [Source Register](Data/Source%20Register.csv) | Source identifiers, links and provenance |
| [Run Analysis.R](Run%20Analysis.R) | Local descriptive analysis and validation |
| [Arithmetic Check](Results/Tables/Arithmetic%20Check.csv) | Direct calculations and counts |
| [References.bib](References.bib) | Manuscript bibliography and additional evidence sources |
| [CITATION.cff](CITATION.cff) | Citation metadata |

## Reproduction

Requires R 4.2 or later; no contributed packages are needed. Run from the repository root:

```sh
Rscript "Run Analysis.R"
```

The GitHub Actions workflow runs the same script and uploads its results. Runtime verification has not been completed in this release; included arithmetic checks are independent of R execution.

## Scope and reuse

The snapshots are irregularly spaced and participation counts do not establish individual usage, welfare or causal changes in financial inclusion.

Third-party materials retain their source terms. See [Research Documentation](Research%20Documentation.md) for attribution and reuse information.
