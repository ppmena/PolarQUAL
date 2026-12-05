# PolarQUAL

[Español](README.md) | [English](README.en.md)

**[▶ Open the PolarQUAL application on Posit Connect Cloud](https://01a24714-a48e-4a3e-240b-40b11ae92222.share.connect.posit.cloud/)**

**Qualitative and Mixed Methods Polar Coordinate Analysis**

PolarQUAL is free, open-source research software built with R and Shiny. It helps researchers organize transcripts, define observation instruments, code qualitative material, and explore sequential relationships through polar coordinates.

![Version](https://img.shields.io/badge/version-0.4.3%20experimental-amber)
![Language](https://img.shields.io/badge/language-R-276DC3)
![Interface](https://img.shields.io/badge/interface-Shiny-008080)
![License](https://img.shields.io/badge/license-GPL--3.0--or--later-blue)

**Current version:** 0.4.3 experimental · **License:** GPL v3 or later · **Interface languages:** Spanish and English. See [releases](https://github.com/ppmena/PolarQUAL/releases).

The `main` branch and the online application include changes under development for version 0.4.4, including interview text editing. The archived 0.4.3 version remains available at its GitHub tag.

> **Scientific warning:** PolarQUAL is under development. Its engine currently implements an exploratory binary-pair analysis using positive and negative lags, adjusted residuals, and a vector transformation. Automated tests have been run locally, but general numerical equivalence with HOISAN or GSEQ and an exact implementation of Anguera's genuine retrospectivity have not been established. External validation remains pending. Do not treat this version as validated statistical software or use it as the sole basis for confirmatory conclusions.

[Online application](https://01a24714-a48e-4a3e-240b-40b11ae92222.share.connect.posit.cloud/) · [Download source ZIP](https://github.com/ppmena/PolarQUAL/archive/refs/heads/main.zip) · [Source repository](https://github.com/ppmena/PolarQUAL) · [Methodology (Spanish)](docs/metodologia.md) · [Report an issue](https://github.com/ppmena/PolarQUAL/issues)

The public Posit Connect Cloud application processes uploaded data on the server. Deployment is manual and does not automatically track GitHub. Avoid uploading sensitive data without a prior privacy assessment. You can also run the application locally.

## Contents

- [Purpose and workflow](#purpose-and-workflow)
- [Features and status](#features-and-status)
- [Installation and launch](#installation-and-launch)
- [Quick start](#quick-start)
- [Interviews and coded matrices](#interviews-and-coded-matrices)
- [Codebooks and dimensions](#codebooks-and-dimensions)
- [Coding](#coding)
- [Inter-coder agreement](#inter-coder-agreement)
- [Sequential analysis](#sequential-analysis)
- [Polar coordinates](#polar-coordinates)
- [Matrices, charts and excerpts](#matrices-charts-and-excerpts)
- [Projects and exports](#projects-and-exports)
- [Using the R engine](#using-the-r-engine)
- [Tests and scientific validation](#tests-and-scientific-validation)
- [Limitations, privacy and reproducibility](#limitations-privacy-and-reproducibility)
- [Troubleshooting](#troubleshooting)
- [Contributing and roadmap](#contributing-and-roadmap)
- [Citation and references](#citation-and-references)
- [License](#license)

## Purpose and workflow

PolarQUAL supports an indirect observation workflow for interviews, focus groups, conversations and other ordered records. It follows a QUAL–QUAN–QUAL path: prepare and segment the material, define categories, code each unit, inspect the resulting matrix, explore sequential associations, and return to the original excerpts for contextual interpretation.

The project aims to offer open functionality related to sequential and polar-coordinate analysis, inspired by established observational methods and software such as HOISAN. It is not a reproduction of HOISAN or GSEQ code, is not affiliated with their developers, and does not claim statistical compatibility with either.

The researcher remains responsible for segmentation, the observation instrument, coding decisions, quality control and interpretation. An association between textual units does not establish causation or the temporal order of events described in the text.

## Features and status

| Area | Capability | Status in 0.4.3 |
|---|---|---|
| Corpus | Import TXT, Markdown and simple DOCX; paste text | Implemented; line/paragraph segmentation is basic |
| Categories | Codebooks, definitions, dimensions and coding rules | Implemented |
| Coding | Present, absent and unreviewed values; simultaneous codes | Implemented |
| Agreement | Observed agreement and binary Cohen's kappa | Basic; two coders on shared units |
| Sequential analysis | Binary pairs, lags, contingency tables and adjusted residuals | Experimental |
| Polar coordinates | Prospective and retrospective Zsum, vectors and charts | Experimental; external validation pending |
| Projects | `.pq` ZIP containing a SQLite project snapshot | Implemented |
| Export | CSV tables, results ZIP and PNG charts | Implemented |
| Inference, consensus, multi-user work and AI | Advanced methods and collaboration | Not implemented |

Implemented functionality is not evidence of full test coverage or scientific validation.

## Installation and launch

The interface supports Spanish and English. A recent stable R 4.x release is recommended; no minimum R version has been certified. RStudio Desktop is optional. A web browser is needed for Shiny. Installation requires an internet connection; the local analysis workflow does not require an external API. Windows, macOS and Linux are intended targets, but comprehensive cross-platform validation remains pending.

Download the [source ZIP](https://github.com/ppmena/PolarQUAL/archive/refs/heads/main.zip) and extract it, or clone the repository:

```bash
git clone https://github.com/ppmena/PolarQUAL.git
cd PolarQUAL
```

From R, install the six dependencies if necessary:

```r
packages <- c("shiny", "zip", "DBI", "RSQLite", "officer", "readxl")
missing <- setdiff(packages, rownames(installed.packages()))
if (length(missing)) {
  install.packages(missing, repos = "https://cloud.r-project.org")
}
```

From the folder containing `app.R`, start the application:

```r
shiny::runApp(appDir = ".", host = "127.0.0.1", launch.browser = TRUE)
```

Or run `Rscript -e 'shiny::runApp(".", host="127.0.0.1", launch.browser=TRUE)'` in a terminal. Some Linux systems may require system libraries for R dependencies. Stop the application in RStudio or with Ctrl+C. Save the project first: there is no automatic session saving.

## Quick start

1. Open the online application or run it locally.
2. Under **Project → Library**, load the short example or the complete example. Confirm replacement if you already have work in the session.
3. Inspect the interviews and the codebook. The [complete example](examples/caso_completo/LEEME.md) contains six fictional interviews, a codebook, coded matrix, and `.pq` project with saved analysis results. Its written guide is in Spanish.
4. In **Coding**, inspect the selected unit and its codes. In **Analysis**, review the readiness message, select lags and threshold, acknowledge the experimental notice and calculate.
5. Select a focal category and one or more matrices. Explore vectors, lags, charts and retrieved excerpts.
6. Save a `.pq` project if you want to keep the interview texts, headers, coding, parameters and available results. Use the results ZIP for tables and charts.

The library includes a synthetic example for learning the interface and four article-data examples: FAPRS, FIAS (900 observations whose published transition matrix can be checked), MathDial, and TalkMoves. See the [citations, licenses, scope, and limitations](examples/article_datasets/README.en.md). FAPRS, MathDial, and TalkMoves data are downloaded from their repositories when selected; the FIAS sequence is included with attribution. MathDial and TalkMoves support sequential reanalysis, not reproduction of the original papers' analyses.

The FAPRS case lets you run the workflow on published data. Each session remains a separate sequence, and its header carries the citation and OSF link. Transcripts are not included. PolarQUAL computes its own residuals and summaries; these are not a numerical reproduction of the article's sequential tests.

## Interviews and coded matrices

| Input | Treatment |
|---|---|
| TXT and Markdown | One unit per non-empty line; optional metadata header |
| DOCX | One unit per paragraph; unsupported document elements are rejected |
| Pasted text | One unit per non-empty line with a chosen sequence identifier |
| CSV or XLSX | Previously coded matrix; the interface reads the first XLSX sheet |
| `.pq` | ZIP project containing a SQLite snapshot |
| `.polarqual` / `.sqlite` | Compatible legacy SQLite snapshot |

PDF, audio, video, automatic transcription and native SDIS/GSEQ import are not currently supported. Define units in accordance with the study protocol before import; the application does not identify semantic units automatically. Each interview is a separate sequence, normally identified by its filename without the extension. Use unique identifiers and do not concatenate independent interviews.

TXT and Markdown can start with a simple metadata header. Each field occupies one line; the header itself is not treated as an analysis unit:

```text
---
Interviewee: P01
Interviewer: Researcher
Date: 2026-01-02
Location: Room 1
---

I have felt nervous before going out.
My sister helps me organize activities.
```

Fields can be reviewed and edited under **Interview → Corpus → Interview details**. Save the header and then the `.pq` project. Metadata are not encrypted; avoid unnecessary identifying information. Nested YAML is not supported. See the [example interview](examples/entrevista_con_cabecera.md).

To correct a manually entered or imported interview, use **Interview → Corpus → Edit interview text**. Select the interview and unit, edit its text and click **Save text**. If the unit was already coded, confirmation is required: that unit's codes are marked unreviewed and saved analysis and agreement results are invalidated. Other units and the header are preserved. The editor changes the text of an existing unit; it does not insert or delete units. Save the `.pq` after editing.

The selected interview can also be downloaded separately as TXT or MD with its header, without categories or results. To preserve segmentation on re-import, each unit must contain text and occupy a single line; correct any internal line breaks first. Numbering gaps are retained. After a header, one blank line is treated as a separator and additional blank lines are gaps.

Blank lines do not create rows but preserve numbering gaps. For example, lines 1 and 3 become units 1 and 3; the engine does not create a lag +2 pair across the missing unit 2. Prepare the material consistently with your protocol.

To import an already coded matrix, first apply the matching codebook, then choose the import option in **Coding**. It replaces the current corpus, so save existing work first. CSV/XLSX columns include `sequence`, positive integer `unit`, optional `text`, and one column per code containing `0`, `1` or `NA`. Headers must match, sequence/unit keys must be unique, and code names must match the applied codebook.

```csv
sequence,unit,text,ANS,CAL,APO
E01,1,"I feel nervous",1,0,0
E01,2,"My sister helps me",0,0,1
E01,3,"Now I feel calm",0,1,0
```

Use UTF-8 comma-separated CSV and quote text containing commas or line breaks. Preserve identifiers with leading zeros as text in Excel. The tiny example above is not sufficient for reliable polar conclusions.

## Codebooks and dimensions

In **Categories**, enter one category per line and apply the codebook. Categories are not generated automatically when interviews are loaded.

```text
ANS | Explicit expression of anxiety
CAL | Explicit expression of calm
APO | Reference to social support
```

A Markdown codebook can be imported as a table with `Código` and `Definición` columns, optionally including all three of `Dimensión`, `Exclusividad` and `Exhaustividad`, or as lines such as `- ANS | Anxiety`. The codebook defines categories; it does not automatically code excerpts. New category values start as `NA`. Removing a category that already contains reviewed `0` or `1` values is rejected to preserve coding. See [example codebooks](examples/codigos_apoyo_social.md).

The applied codebook can be downloaded separately as MD or TXT. Choose MD to import the file again using PolarQUAL's codebook selector.

The advanced format is `CODE | definition | dimension | exclusivity | exhaustivity`. Codes must start with an ASCII letter and contain only letters, digits and underscores; `sequence`, `unit` and `text` are reserved. Definitions cannot contain vertical bars or line breaks.

| Exclusivity | Exhaustivity | Rule within a dimension |
|---:|---:|---|
| 0 | 0 | Zero or several categories |
| 1 | 0 | At most one category |
| 0 | 1 | At least one when coding is complete |
| 1 | 1 | Exactly one when coding is complete |

All codes in a dimension share its rules. Exclusivity is checked even when codes remain unreviewed; exhaustivity is required once all codes in that dimension have been reviewed. Categories without a dimension are independent. Maintain a separate coding manual with operational definitions, inclusions, exclusions, examples, segmentation and consensus rules.

Choose the interface language under **Project → Options**; the preference is stored in the browser. User-provided text and categories stay in their original language. Contextual help is available in each area and general help is available from the menu.

## Coding

In **Coding**, select an interview and unit, read the full excerpt and select all present categories. Confirm the unit only after reviewing every category: selected categories become `1` and the others `0`. Marking a unit unreviewed restores `NA` for all its codes. Previous/next controls help navigate units; the selector also previews the text.

The matrix has one row per unit and one column per category. Concurrent codes do not imply an ordering within a unit. **Analysis** lists units and categories still needing review and blocks calculation while any category is `NA`. Units are not automatically removed, since that could change the sequence and lags. The R engine can accept missing values and excludes affected pairs from the relevant counts; document this distinction if using the engine directly.

## Inter-coder agreement

The **Agreement** area accepts two CSV matrices with the same sequence and unit keys and the applied codebook. Researchers must verify that the underlying segments and code meanings match. For each binary code, the application reports the number of jointly known observations, observed agreement and Cohen's kappa: κ = (Pₒ − Pₑ)/(1 − Pₑ). Kappa is not estimable when Pₑ = 1.

Interpret agreement in the light of prevalence, sample size and study design. The current tool does not evaluate segmentation boundaries, calculate a full multinomial agreement coefficient or resolve disagreements into a consensus matrix.

## Sequential analysis

A lag is a distance in unit numbers within one sequence, not a time interval. For each ordered focal/target category pair and lag `k`, the engine examines focal(t) and target(t+k). Both endpoints and all intermediate unit numbers must exist in the same sequence. Pairs with a missing value in either relevant code do not contribute to that table.

Lag zero records co-occurrence and appears in lag tables, but is excluded from polar Zsum. For a binary pair, let `a`, `b`, `c` and `d` be the counts of present/present, present/absent, absent/present and absent/absent, respectively. Then:

```text
N = a + b + c + d;  pF = (a + b)/N;  pT = (a + c)/N
E = N × pF × pT
Z = (a − E) / sqrt(E × (1 − pF) × (1 − pT))
```

The conditional probability of target presence given focal presence is `a/(a+b)` when defined. A zero or undefined residual denominator yields `NA`. Tables with any expected frequency below 5, or no valid pairs, are flagged as sparse. The absence of that flag does not by itself validate inference.

Counts are pooled across interviews before residuals are calculated, so longer interviews can contribute more pairs. Positive and negative lags retain the focal category at `t`; the retrospective and prospective Zsum matrices are transposes in this engine. This binary-pair model is not a certified implementation of all GSEQ recording types, and the relationship to genuine retrospectivity needs validation. Dependence between lags and within interviews is not corrected.

## Polar coordinates

For `m` lags in each direction, excluding zero:

```text
X = prospective Zsum   = sum(Z[+1] ... Z[+m]) / sqrt(m)
Y = retrospective Zsum = sum(Z[−1] ... Z[−m]) / sqrt(m)
radius = sqrt(X² + Y²)
angle = atan2(Y, X) × 180 / π, expressed from 0 to less than 360 degrees
```

If any selected lag residual is missing, the complete vector is not estimated. The four quadrants use the signs of `(X,Y)`: I `(+,+)`, II `(−,+)`, III `(−,−)`, IV `(+,−)`. A zero coordinate is labeled `Axis`; a zero-radius vector has no defined angle. These describe statistical associations, not causal effects.

The default radius threshold, 1.96, is **descriptive and conventional**; it is not a calibrated joint 5% significance test. Under independent standard-normal coordinates, the radius follows a Rayleigh distribution and the 5% critical value is approximately 2.4477, with a theoretical false-positive rate of about 14.6% at 1.96 (Rodríguez Medina et al., 2026). These assumptions have not been established for PolarQUAL's Zsum values. The user can change the threshold; adjusted p values, permutations and confidence intervals are not provided.

## Matrices, charts and excerpts

The interface accepts 1–20 lags per direction and up to 50 categories. It calculates all ordered pairs, including self-pairs; with `C` codes and `m` lags, this yields `C²` vectors and `C²(2m+1)` lag rows. An indicator is displayed during calculation. Several result matrices can be selected for display at once.

Matrices include prospective and retrospective Zsum, radius, angle, quadrant and threshold status. Rows represent focal categories and columns target categories. `vectors.csv` summarizes the vectors; `lags.csv` contains the contingency counts, expected `a` frequency, conditional and marginal probabilities, residuals and sparse flags.

The plot shows vectors for a chosen focal category with equally scaled axes. In excerpt retrieval, select focal and target categories and a lag to inspect eligible unit pairs, values and contingency cells. The screen shows the first 100 rows; CSV export contains all retrieved pairs. Both presences and absences contribute to the tables. Interpretation requires returning to the full context.

## Projects and exports

**Project → Save project .pq** downloads a ZIP file containing `project.sqlite`. A project can be saved before coding, with only interviews or only categories. The current schema (4) records segments, codebook, interview headers, coding and, when available, analysis settings, lag results, vectors and agreement results. On opening a project, matrices are reconstructed from saved vectors. Changing coding or parameters invalidates the previous analysis. Selected display categories and matrices are not saved, and original coder files and byte-for-byte source documents are not preserved.

Legacy schemas 1–3 can be read; schemas 1–2 do not contain saved analysis settings or results and require recalculation. Older versions that only support schema 3 cannot open newly saved schema 4 projects.

The **results ZIP** contains all calculated matrices, vectors, lags, PNG charts for each focal category, the codebook, coded matrix without the text column and analysis configuration. It does **not** contain interview text or headers; use `.pq` to save those. CSV exports can contain text. Identifiers and codes can remain sensitive even when the text column is omitted. Native Word, Excel and PDF report export is not provided.

**Coding → Download coding** exports units, text and codes as CSV, TXT or MD, without headers or analysis results. CSV can be imported again. TXT contains comma-separated data with a `.txt` extension; MD is a table for reading and is not supported as a matrix import.

## Using the R engine

The R functions can be sourced independently of Shiny. The [Spanish README's programmatic example](README.md#14-uso-programático-desde-r) includes a complete synthetic dataset and calls to `analyze_polar`, `plot_polar`, `retrieve_pairs`, `save_project` and `load_project`. Main modules are `R/engine.R`, `R/corpus.R`, `R/dimensions.R`, `R/import.R`, `R/project.R` and `R/retrieval.R`.

For real data, save to a private, explicitly selected path that does not already exist: `save_project` does not overwrite existing files. The repository is not currently a formal R package and has no `DESCRIPTION`, `NAMESPACE` or `renv.lock`.

## Tests and scientific validation

With dependencies installed, run the tests from the repository root:

```bash
Rscript tests/test_engine.R
Rscript tests/test_independent.R
Rscript tests/test_markdown_book.R
Rscript tests/test_project_analysis.R
Rscript tests/test_example_complete.R
Rscript tests/test_navigation.R
Rscript tests/test_functional.R
Rscript tests/test_formats.R
Rscript tests/test_interview_metadata.R
Rscript tests/test_interview_edit.R
Rscript tests/test_component_exports.R
Rscript tests/test_analysis_readiness.R
Rscript tests/test_plot_and_matrices.R
```

The tests cover numerical examples, edge cases, persistence, formats, metadata and Shiny workflows. Independent checks compare residuals against R's `chisq.test` and test pair enumeration and vector geometry. The suite has been run locally on Windows with R 4.3.1; coverage has not been measured. GitHub Actions defines runs for Windows, macOS and Linux; inspect the [current Actions results](https://github.com/ppmena/PolarQUAL/actions) for their status.

One synthetic case was compared with GSEQ 5.1.23 for lags −5 to −1 and +1 to +5. Observed frequencies matched and expected frequencies and adjusted residuals agreed within export rounding. The [comparison procedure and limitations](docs/validacion-gseq.md) are documented in Spanish. General equivalence with GSEQ, comparison with HOISAN, and validation of genuine retrospectivity remain open. This narrow comparison does not validate the application as a whole.

## Limitations, privacy and reproducibility

- Segmentation is based on lines or paragraphs; the tool does not infer meaning units or identify speakers. Complex DOCX documents may be rejected.
- Original files are not retained byte for byte; preserve them separately. `.pq` projects contain interview text and are not encrypted.
- Two-coder agreement requires shared units; consensus, boundary agreement and multi-user workflows are not implemented.
- Time-based records, SDIS/GSEQ import, multilevel models, group comparison, network analysis and calibrated inference are not implemented.
- Uploaded content in the public deployment is processed remotely. The local server binds to `127.0.0.1`; do not expose it publicly without an institutional security assessment.
- Do not commit real interviews, project files, participant data, exports or credentials to the public repository. `.gitignore` is not a privacy guarantee.
- Pseudonymize where appropriate, use private storage and access controls, and review re-identification risk before sharing excerpts or matrices.
- Retain the source data, protocol, codebook, project snapshot, results configuration, exact repository commit and R `sessionInfo()` for reproducibility.

## Troubleshooting

| Problem | Check |
|---|---|
| R cannot find `app.R` | Set the working directory to the extracted repository root. |
| Missing R package | Install the six dependencies listed above. |
| DOCX import fails | Convert to UTF-8 TXT and check unit order. |
| Duplicate sequence or invalid code | Use unique interview identifiers and valid ASCII code names. |
| Unreviewed units block analysis | Finish coding; do not indiscriminately replace `NA` with zero. |
| No vector is drawn | Check missing lags, gaps, constant margins and valid pairs. |
| A project cannot open | Check `.pq` or legacy SQLite format and schema compatibility. |
| A session was lost | Restore the last saved project; there is no autosave. |

For unresolved problems, open an [issue](https://github.com/ppmena/PolarQUAL/issues) with reproduction steps, the R version and a minimal synthetic example. Do not attach confidential data.

## Contributing and roadmap

Priority goes to methodological validation, test coverage and reproducibility. Other work includes improved segmentation, multi-coder consensus, audit history, reporting, packaging and study of appropriate null models. See [ROADMAP.md](ROADMAP.md). Contributions should use a branch and pull request; statistical changes should include assumptions, references, test cases and acceptance criteria.

## Citation and references

Until a dedicated publication or DOI-backed archive is available, a provisional software citation is:

> PolarQUAL. (n.d.). *PolarQUAL: Qualitative and Mixed Methods Polar Coordinate Analysis* (version 0.4.3 experimental) [Software]. GitHub. https://github.com/ppmena/PolarQUAL

Record the exact commit used and describe the experimental status, coding protocol and statistical conventions. The [Spanish README](README.md#22-referencias-bibliográficas-apa-7) contains the bibliography and its links to the methods, including Anguera et al. (2018, 2020), Bakeman and Quera (2011), Haberman (1973), Sackett (1980), and Rodríguez Medina et al. (2026).

## License

Original PolarQUAL material is licensed under the **GNU General Public License, version 3 or later** (`GPL-3.0-or-later`); see [LICENSE](LICENSE). The license permits use, study, modification and redistribution, including commercial use, under its conditions. Preserve copyright notices and comply with the applicable source-code and licensing obligations when distributing modified versions. Dependency and third-party material licenses are separate. The software is provided without warranty.

The University of Seville's [idUS software guide](https://guiasbus.us.es/idus/software) recommends CC BY and uses a separate non-exclusive deposit authorization. The requested treatment of GPL code and repository metadata is subject to confirmation by idUS; deposit and acceptance are not assumed.
