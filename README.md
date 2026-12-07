![Odds ratios from the stepwise logistic model, with 90% confidence intervals](<WhatsApp Image 2026-12-08 at 12.24.50 AM.jpeg>)

# Modernization and Social Boundaries in China

Does a highly technological society keep conservative social boundaries?

## The question

Whether a highly technological society such as China maintains conservative social boundaries, measured on one concrete attitude: whether the respondent would accept a homosexual neighbour. The analysis asks which social attitudes and which demographics move that boundary, and by how much.

## The data

World Values Survey Wave 7, China sample (2018). The WVS data is **not included**; it is available from the WVS website after registration.

The outcome is binary: 2,948 respondents, of whom 2,120 (72%) are unwilling to have a homosexual neighbour and 828 (28%) are willing. Negative codes (-1, -2) were treated as invalid or missing responses and removed; missing values were minimal and there were no duplicate rows.

## The method

Categorical analysis in R in two parts. The first part builds univariate frequency distributions, joint and conditional probabilities, then odds ratios with their confidence intervals, chi-square tests of independence and measures of association. The second part fits a binary logistic regression by maximum likelihood, explores interaction terms, selects a model by stepwise elimination, checks goodness of fit (Pearson chi-square), compares the full and stepwise models by likelihood ratio test, checks multicollinearity with GVIF, and assesses discrimination with an ROC curve before choosing a classification cutoff.

## Main finding

**Technology is not what moves the boundary; authority, work and age are.** Emphasis on technology is independent of the attitude (χ² = 3.9806, df = 2, p = 0.1367), while respect for authority (χ² = 16.871, df = 2, p = 0.000217), work as a duty (χ² = 26.225, df = 4, p = 2.85e-05), age (p < 2.2e-16) and location (χ² = 16.413, df = 1, p = 5.093e-05) all are related to it.

In the bivariate odds ratios, urban respondents have 42.4% higher odds of accepting a homosexual neighbour than rural ones (OR 1.424, p ≈ 0.028), while sex (OR 1.000322, p ≈ 0.996) and happiness (OR 1.255, confidence interval includes 1) show no significant difference.

The stepwise logistic model, predicting unwillingness, is

logit = 0.25276 + 0.27979·D1 + 0.22658·D2 − 0.33494·D3 + 0.09176·D4 + 0.69531·D5 + 1.19645·D6 − 0.16346·D7

and the four significant coefficients read as odds ratios of 1.254 for treating respect for authority as a good thing (90% CI 1.0173–1.543), 0.716 for being happy (0.519–0.973), 2.004 for the 40–49 age group (1.313–3.047) and 3.307 for 50 and over (2.181–4.996). The age group 20–29, agreeing that work is a duty, and living in an urban area have intervals that include 1, so they stay in the model as controls without a significant effect of their own.

The model fits adequately (Pearson chi-square p = 0.403 for the full model, 0.432 for the stepwise one; likelihood ratio test between them p = 0.617) and has no multicollinearity problem (all GVIF values close to 1), but it discriminates poorly: AUC = 0.64. At the default 0.5 cutoff it is almost perfectly sensitive (99.5%) and almost never specific (1.9%), which the report reads as a model that calls nearly everyone unwilling. The report's final choice is the stepwise model at an optimal cutoff of 0.76, with an accuracy of 59.2%.

The report's conclusion is that the boundary is held not by technology but by the conservative attitudes that come with age and with respect for authority, and that happiness works the other way.

## Tools used

`R`: contingency tables and proportions, `epitools` for odds ratios, `chisq.test` and association measures for the tests of independence, `glm` for the binary logistic model with stepwise selection, GVIF for multicollinearity, and `pROC` for the ROC curve, the AUC and the cutoff choice.

## How to run / reproduce

The model-comparison code is in `china-code.R`, transcribed from the appendix of part two, pages 14 to 16, where it appears as screenshots. It has not been run: download the WVS Wave 7 China file, build the variables it names, and run it in R.

## Contents

- README.md — this file.
- `WhatsApp Image 2026-12-08 at 12.24.50 AM.jpeg` — the banner image above.
- china-modernization-boundaries-report.pdf — the full project in one file, 50 pages: the first report (34 pages) followed by part two (16 pages), in that order and with the original page numbers.
- china-code.R — the model-comparison code from the appendix, transcribed from the report's screenshots.

## Notes

- No raw datasets, exam papers, lecture material, or third-party work are included in this repository.
- Where a dataset is public, the source is named above so you can download it yourself.
- The report is included as submitted, with the five student ID numbers on the two cover pages removed.
- Every figure quoted above is taken from `china-modernization-boundaries-report.pdf`: the odds ratios and chi-square tests come from part one, the logistic model, its fit statistics and the cutoff from part two.

---

Hamsa Hani Elassal · [github.com/Hamsa-Elasaal](https://github.com/Hamsa-Elasaal)
