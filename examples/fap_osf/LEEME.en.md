# Published study: FAPRS sequences

## Article

Muñoz-Martínez, A. M., Stanton, C. E., Ta, J. D., Molaie, A. M., & Follette, W. C. (2022). *Linking process to outcome in Functional Analytic Psychotherapy: Evaluating the behavioral mechanism of change of a process-based therapy*. **Journal of Contextual Behavioral Science, 24**, 102–111. https://doi.org/10.1016/j.jcbs.2022.04.001

The article studies three Functional Analytic Psychotherapy cases using a multiple-baseline design. It uses FAPRS coded sequences and sequential analysis to examine therapist responses to clients' clinically relevant behaviors.

## Data and materials

- Open access article: https://doi.org/10.1016/j.jcbs.2022.04.001
- Authors' OSF project: https://osf.io/rw26b/
- Original workbook: `Data / Raw Data FAPRS Sequences / Raw data code sequences.xlsx` on OSF. The library downloads it from OSF when **Project → Library → Load FAP study (OSF)** is selected and checks its MD5 hash.
- The workbook contains participant/session code sequences and a sheet mapping numeric values to FAPRS codes. The library turns each session into a separate sequence and stores the article citation and OSF link in each sequence header.

The raw workbook is not included in this repository because OSF does not state a reuse license for this project. It is fetched from the public source when the example is loaded. Session transcripts are not included; units contain codes, not discourse text.

## Run it in PolarQUAL

1. Select **Project → Library → Load FAP study (OSF)**. Internet access is required.
2. Review the imported categories and headers, which preserve the citation and provenance.
3. Under **Analysis**, set the lags and descriptive threshold, accept the experimental notice, and click **Calculate**.
4. Review the matrices and lag table. Save a `.pq` project to keep the results.

## What this checks

This example checks that PolarQUAL downloads and reads a real data source, separates sessions, attaches the codebook, preserves the reference in headers, and runs its analysis on observed coded sequences.

It is not a numerical replication of the article. The study calculates transition probabilities and contingency-table tests focused on particular relationships; PolarQUAL applies its own exploratory binary-residual calculation for each pair and aggregates lags into vectors. PolarQUAL output must not be presented as a reproduction or validation of the published results.

Full operational definitions belong to the FAPRS system and should be checked in the article and FAPRS manual. Brief code descriptions in the imported codebook identify labels; they do not replace coder training or the coding manual.
