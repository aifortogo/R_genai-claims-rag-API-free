# Insurance claims triage with RAG, in R 🇹🇬

**An [AI for Togo](https://github.com/aifortogo) use case: from free-text insurance claims to a justified, clause-cited recommendation, with no API key needed.**

Claims handlers receive new claims as unstructured text (emails, statements, incident reports). They read each one, look up the applicable clause in the general conditions, and decide: **covered**, **excluded** or **to verify**. This manual look-up creates bottlenecks, slows settlement and raises costs.

This project builds a **co-pilot**: it retrieves the relevant clauses and proposes a structured pre-triage, where every recommendation is justified by the clause it cites. It does not make opaque decisions.

> **Disclaimer.** All data is **synthetic** (generated from templates) and the "LLM" is a **simulated, rule-based generator**, on purpose, so that no API key is required. The figures measure the **retrieval and the mechanics of the pipeline**, not the quality of a real LLM. No real insurer, client or contract is involved.

## Why RAG?

| | Supervised classification | RAG (retrieval-augmented generation) |
|---|---|---|
| Labels needed | Thousands, and again for each language | A small set, only to measure and tune |
| Contract changes | Retraining | Edit the clause, no retraining |
| Cites a clause | No | Yes, natively |

## What is in the project

- **Synthetic data**: 34 fictitious clauses (home and motor) and 438 labelled claims (176 for tuning, 262 for testing), written from templates with noise (pleasantries, typos, missing accents)
- **RAG pipeline written without a search library**, to show the mechanics:
  1. query cleaning: remove sentences carrying amounts, documents and delays, and extract them separately
  2. product filter: search only home or motor clauses
  3. retrieval: BM25 and TF-IDF, combined by rank fusion (RRF)
  4. generation: structured JSON with coverage, decision, cited clause, priority, amount and "to verify" flag
  5. confidence threshold: send low-confidence claims to a human
- **Evaluation** on the test set, ablation study, comparison with a supervised baseline, and a selective-automation curve
- **Illustrative business case** (hours saved, net gain, payback)
- **Adapter for a real LLM** (`ellmer`, structured output, with a safeguard if the cited clause was not retrieved)

## Main results (test set, 262 claims)

| Retrieval | recall@1 | recall@3 | recall@5 | MRR |
|---|---|---|---|---|
| BM25 | 0.622 | 0.828 | 0.935 | 0.745 |
| TF-IDF | 0.588 | 0.836 | 0.931 | 0.726 |
| RRF fusion | 0.599 | 0.824 | 0.935 | 0.730 |

BM25 alone does almost as well as the fusion on this data.

**What improved the retrieval.** Decision accuracy went from 66.8 % (naive RAG) to 75.6 % with the product filter and the query cleaning. These two steps weigh more than score fusion: administrative noise and confusion between products were the real problems.

| Model | Decision accuracy |
|---|---|
| Naive RAG | 66.8 % |
| Final RAG (simulated generator) | 75.6 % |
| Supervised baseline (multinomial regression on TF-IDF) | 91.2 % |
| Ceiling: right clause in the top 3 | 82.4 % |

On templated data the supervised model wins, but it needs labelled history. The RAG needs labels only to measure and tune.

**Automation with a safeguard.** A confidence threshold chosen on the tuning set to target 90 % accuracy automated 63.4 % of test claims, with 84.9 % accuracy (25 errors out of 166). **The threshold did not transfer.** This negative result is kept on purpose: in practice, calibrate on a separate set, with a margin.

## Business case (illustrative)

Only the automation rate and the error rate are measured. Volumes, costs and handling times are **assumptions to replace with the figures of the target company**.

| Scenario | Automation | Errors | Net gain / year (€) | Payback (months) |
|---|---|---|---|---|
| Prudent | 40 % | 15 % | 52,133 | 20.7 |
| Base (measured rates) | 63.4 % | 15.1 % | 88,254 | 12.2 |
| Optimistic | 70 % | 7 % | 139,400 | 7.7 |

## Limits

- Templated data is cleaner than real claims.
- The simulated generator cannot say anything about a real LLM. Priority and "to verify" flag accuracy are near-perfect only because the simulator applies the same rules that created the labels, which is circular.
- The solid results are the **retrieval** ones (right clause in the top k), which do not depend on the generator.
- Lexical retrieval only, without embeddings.
- The confidence threshold is poorly calibrated.

## How to run

```r
# From the project folder
Rscript R_genai-claims-rag-API-free/gen_data.R     # data/conditions_generales.md, data/claims.csv
Rscript R_genai-claims-rag-API-free/run_eval.R     # results/metrics.json, predictions.csv, selective_curve.csv
Rscript R_genai-claims-rag-API-free/make_figures.R # results/figures
Rscript R_genai-claims-rag-API-free/roi.R          # results/roi.csv
```

The only extra package for the baseline is `nnet`. The `ellmer` adapter is optional and needs an API key.

## Next steps

- [ ] Measure a real LLM on the top 5 retrieved clauses, with the same test set
- [ ] Add embeddings and a re-ranker (`ragnar`) and compare with the lexical approach
- [ ] Recalibrate the threshold on a separate set, with a margin
- [ ] Test on real, anonymised general conditions

## Contribute

Ideas, improvements, corrections and translations are welcome.
Open an **Issue**, or fork the repository and send a **Pull Request**. Please use synthetic or public data only.

## License

MIT, see `LICENSE`. You are free to use, adapt and share, with attribution.

## Author

Maurice Teko, [AI for Togo](https://github.com/aifortogo)

