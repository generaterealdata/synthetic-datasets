# Customer Churn Benchmark with Known Ground Truth

**7 versions of 100K customers: clean, noise, MNAR, drift, leakage, shortcut, bias**

> **Made with [GenerateRealData](https://www.generaterealdata.com?ref=github).** GenerateRealData makes realistic synthetic data of every kind for testing, demos and AI: SQL databases with many linked tables, NoSQL collections, knowledge graphs, time series, PDF and Word documents, AI-written text, and AI/ML training data with known truth (the true rule behind every label, the best score a model can reach, and every planted problem labelled). Describe what you need in plain English, or upload your SQL schema or a sample of your data, and get a dataset like this one in minutes. IDs match across tables, totals add up, and your business rules hold on every row. It has a broad library of built-in generators for realistic test data. **Start free at [www.generaterealdata.com](https://www.generaterealdata.com?ref=github)**, no card needed, or write to support@generaterealdata.com.

A telecom customer churn **benchmark with known ground truth**: seven versions of the same **100,000 subscribers** (70,000 train, 15,000 validation, 15,000 test each) generated from one calibrated churn rule with shared customer IDs and a fixed seed. Six versions each isolate a single real-world ML failure mode - label noise, MNAR missingness, concept drift, target leakage, a train/validation shortcut, and biased labels - while the `clean` version gives the defect-free reference.

| | |
|---|---|
| Versions | 7 versions of the same 100,000 telecom customers (700,000 rows in all) |
| Splits per version | `train.csv` (70,000), `valid.csv` (15,000), `test.csv` (15,000) |
| Full data | [Kaggle](https://www.kaggle.com/datasets/generaterealdata/customer-churn-benchmark-known-truth) |
| Sample in this folder | [`sample/`](sample/) (first 100 customers per version plus `benchmark_summary.csv`) |
| Licence | [CC BY 4.0](../LICENSE) |

![Benchmark scores across all 7 versions](visuals/benchmark_scores.png)

## What "known ground truth" means

On real datasets, nobody knows whether a model stops at AUC 0.84 because better features exist or because the problem itself has an irreducible noise ceiling. Here we wrote the exact probability model before any labels were sampled:

- **Per-row latent truth (`row_truth.csv`):** Every version includes `true_probability`, unbiased `true_label`, observed `churned`, `label_flipped` (noise indicator), and `label_biased` (in `biased_labels`).
- **Theoretical ceiling (`best_possible` in `answer.json`):** The score of the true probability function on the held-out `test.csv` split, with a 90% bootstrap interval and two built-in baselines (logistic regression and gradient-boosted trees).
- **Exact machine-readable specification (`answer.json`):** Lists every rule term, variance importance share, and the exact planted problem (flipped label count, MNAR columns, drift start date, leakage column, shortcut correlation by split, or fairness shift).

## The 7 versions and benchmark scores

| Version | Split | Planted problem | Best possible AUC (90% CI) | Gradient-boosted trees AUC | Logistic regression AUC | Extra note |
|---|---|---|---:|---:|---:|---|
| `clean` | stratified | None (clean reference) | 0.8408 (0.8276-0.8514) | 0.8383 | 0.8219 | Reference baseline |
| `label_noise` | stratified | 10% label noise on harder rows | 0.8185 (0.8098-0.8297) | 0.8161 | 0.8032 | 9,988 rows flipped (borderline) |
| `missing_mnar` | stratified | 15% missing not at random (MNAR) | 0.8418 (0.8294-0.8531) | 0.8350 | 0.8218 | True values in missing_cells.csv |
| `drift` | time | Gradual concept drift | 0.8755 (0.8653-0.8838) | 0.8433 | 0.8320 | Starts 2025-08-07 (4x Monthly charges weight) |
| `leakage` | stratified | Post-outcome column (retention_offer_sent) | 0.8480 (0.8368-0.8582) | 0.8437 | 0.8277 | With leak col: 0.9799 |
| `shortcut` | stratified | Train/valid shortcut (record_source) | 0.8408 (0.8276-0.8514) | 0.6770 | 0.6734 | On valid split: 0.9800 |
| `biased_labels` | stratified | 1.5x Female label bias (gender) | 0.7720 (0.7600-0.7843) | 0.7887 | 0.7674 | 5,197 labels changed (1.51x Female rate) |

Top-level `benchmark_summary.csv` stores this full comparison table (including 90% bootstrap intervals and accuracy) so scripts can check models across every version programmatically.

![How drift, shortcuts, and label bias behave in the data](visuals/problem_mechanics.png)

### What each version plants and where it is labelled

- **`clean`:** Reference benchmark at medium difficulty (true ceiling AUC 0.8408, boosted trees 0.8383, logistic regression 0.8219).
- **`label_noise`:** 10% label noise concentrated on borderline customers (where `true_probability` is near 0.5). Exactly `9,988` labels are flipped, lowering ceiling AUC to 0.8185. Every flipped row is flagged in `label_noise/row_truth.csv` (`label_flipped = 1`) alongside clean `true_label`.
- **`missing_mnar`:** 15% missingness not at random (MNAR - higher values are blanked more often) across `satisfaction_score` (15,164, 15.16%), `days_since_last_login` (14,938, 14.94%), `total_charges` (15,051, 15.05%). All 45,153 true hidden values are saved in `missing_mnar/missing_cells.csv` (`row_id`, `column`, `true_value`).
- **`drift`:** Gradual concept drift starting `2025-08-07`, paired with a chronological time split (`train` early 2025, `valid` mid-2025, `test` late 2025). The effect of `monthly_charges` grows 4x stronger, raising late-year churn ceiling AUC to 0.8755 while models trained on early months stall at 0.8433.
- **`leakage`:** Adds `retention_offer_sent` (1 if a retention offer went out after cancellation). Including it pushes logistic regression to AUC 0.9799 (far above the real-feature ceiling 0.8480); dropping it brings boosted trees back to 0.8437.
- **`shortcut`:** Adds `record_source`, a collection artifact that agrees with `churned` 94.9% of the time in `train` and `valid` (validation AUC 0.9800), then drops to 50.4% (chance) in `test`, collapsing test AUC to 0.6734-0.6770.
- **`biased_labels`:** Adds `gender` (`Female` / `Male`; never used by the true churn rule, which gives both groups about 20% churn). `5,197` Female labels were flipped from 0 to 1 (`label_biased = 1` in `biased_labels/row_truth.csv`), raising the observed Female churn rate to 1.5 times the Male rate (30.3% vs 20.1%).

## The true rule

Every customer's latent probability follows `P(churned = 1) = 1 / (1 + exp(-(scale * F + intercept)))` (plus concept drift term in `drift`), where `scale = 1.7049`, `intercept = -2.0475`, and `F` standardizes the weighted sum of these 11 customer signals:

| Rule component | Column | Form | True variance share |
|---|---|---|---:|
| Month-to-month contract | `contract_type` | score of contract_type (see mapping) | 27.6% |
| Short tenure | `tenure_months` | log(1 + tenure_months) | 22.8% |
| Monthly charges | `monthly_charges` | monthly_charges | 4.6% |
| More than 1 support ticket | `support_tickets_90d` | max(0, support_tickets_90d - 1) | 8.2% |
| Days since last login | `days_since_last_login` | log(1 + days_since_last_login) | 11.2% |
| Satisfaction score | `satisfaction_score` | satisfaction_score | 14.6% |
| Autopay | `autopay` | autopay | 3.6% |
| Products held | `products_held` | products_held | 2.1% |
| Month-to-month contract with high charges | `contract_type, monthly_charges` | standardized contract_type x standardized monthly_charges | 3.6% |
| Age (young and old customers leave more) | `age` | (age - its mean) squared | 0.9% |
| Discount | `discount_pct` | discount_pct | 0.9% |

## How to use this benchmark

- **Imputation and cleaning (`missing_mnar`):** Fit your imputer on `train.csv` / `valid.csv` / `test.csv`, score imputed cells against true values in `missing_cells.csv`, and compare downstream AUC against `clean`.
- **Noise-robust training (`label_noise`):** Evaluate sample weighting, confident learning, or focal loss against clean `true_label` in `row_truth.csv`.
- **Leakage and shortcut auditing (`leakage`, `shortcut`):** Test automated feature-audit pipelines; any model beating `best_possible` in `answer.json` or plunging between `valid.csv` and `test.csv` flags a bug.
- **Drift monitoring (`drift`):** Measure sliding-window performance and importance shifts on `monthly_charges` across `snapshot_date`, and benchmark retraining or sample decay.
- **Fairness and debiasing (`biased_labels`):** Train fairness-constrained models on biased `churned` labels and evaluate both disparity and accuracy against unbiased `true_label` in `row_truth.csv`.

## Good to know

- **Columns to drop before modeling real features:** `customer_id`, `snapshot_date`, plus `retention_offer_sent` in `leakage` (unless testing leakage detectors) and `record_source` in `shortcut` (unless testing shortcut vulnerability).
- **Biased labels score nuance:** In `biased_labels`, a gradient-boosted model using `gender` achieves AUC 0.7887 on observed biased `test.csv` labels, above `best_possible` (0.7720) which comes from the unbiased latent probability - use `row_truth.csv` (`true_label`) when evaluating fairness.
- **Base customer comparability:** All 7 versions share seed `20261126` and identical customer IDs (`C0000001` to `C0100000`) and base customer attributes before each version applies its single transformation.

## How it was made

Fully synthetic: generated locally with the [GenerateRealData](https://www.generaterealdata.com/ml-training-data-generator/?ref=github) AI/ML training data engine (`churn` scenario, fixed seed `20261126`), one of the largest libraries of built-in generators of any test data generator. No real customer, account, or billing record is in the data, and nothing was edited by hand after generation. Full generation specs (`generation.json`), schema, and sample files live in [GitHub](https://github.com/generaterealdata/synthetic-datasets/tree/main/churn-benchmark-known-truth).

## Licence

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Use it for anything, including commercial work; please credit "Customer Churn Benchmark with Known Ground Truth, GenerateRealData" with a link to https://www.generaterealdata.com.
