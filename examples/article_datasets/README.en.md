# Three research article datasets

Load these examples from **Project → Library**. Each sequence header stores its citation, data link, license, and scope note; these fields are retained in a saved PQ project.

## 1. FIAS: interaction in a Chinese language lesson

The paper publishes the complete sequence of 900 FIAS observations (3-second intervals) in Table 2 and the matrix of 899 pairs in Table 3. PolarQUAL loads the sequence transcribed from that table, with all ten categories. This is the most direct check: compare its pairs and matrix with the values printed in the article. The sequence is included under **CC BY 4.0**, with attribution.

Reference: Guo, X., Yang, W., & Guo, Y. (2025). “Analyzing Teacher–Student Verbal Interaction in Elementary Chinese Comprehensive Class: Insights from Flanders Interaction Analysis System”. *Behavioral Sciences, 15*(4), 429. [Article and data](https://doi.org/10.3390/bs15040429).

## 2. MathDial: mathematics tutoring

PolarQUAL downloads the published test split (test.csv) from the [MathDial repository](https://github.com/eth-nlped/mathdial). It preserves turn order, text, and the tutor-move labels; simulated student turns use a separate category. The paper evaluates a dialogue dataset and tutoring models, not lag or polar-coordinate analyses. This example supports exploratory sequence analysis in PolarQUAL; it does not reproduce the paper’s original metrics. The dialogues pair human teachers with language-model-simulated students. Data license: **CC BY 4.0**.

Reference: Macina, J., Daheim, N., Chowdhury, S., Sinha, T., Kapur, M., Gurevych, I., & Sachan, M. (2023). “MathDial: A Dialogue Tutoring Dataset with Rich Pedagogical Properties Grounded in Math Reasoning Problems”. *Findings of EMNLP 2023*, 5602–5621. [Paper](https://doi.org/10.18653/v1/2023.findings-emnlp.372).

## 3. TalkMoves: K–12 mathematics lessons

PolarQUAL downloads test_data_63.xlsx, a public subset with 63 lessons. It converts each labelled sentence into an event and keeps the transcript text. The paper evaluates discourse-move classification models; PolarQUAL’s lag analysis is a sequential reanalysis, not the paper’s original analysis. The library retrieves the data when this example is selected; the Excel file is not embedded in this repository. Dataset license: **CC BY-NC-SA 4.0**. A PQ project containing these data remains subject to that license: attribution, non-commercial use, and share-alike for adaptations.

Reference: Suresh, A., Jacobs, J., Harty, C., Perkoff, M., Martin, J. H., & Sumner, T. (2022). “The TalkMoves Dataset: K-12 Mathematics Lesson Transcripts Annotated for Teacher and Student Discursive Moves”. *LREC 2022*, 4654–4662. [Paper](https://aclanthology.org/2022.lrec-1.497/) · [Repository and license](https://github.com/SumnerLab/TalkMoves).

## Interpreting results

These examples exercise imports, sequence codes, headers, matrices, and plots with data from different studies. Exact agreement with a publication requires the same data, segmentation, parameters, and statistics. The FIAS transition-frequency matrix can be compared with the published matrix; MathDial and TalkMoves illustrate exploratory reanalyses of datasets originally released for other purposes.
