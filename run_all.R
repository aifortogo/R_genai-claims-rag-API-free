# Reproduit tout le projet en R (~2,5 min). Prérequis : R >= 4.3 avec jsonlite, ggplot2, nnet.
# Optionnel : ellmer (LLM réel) -> voir R/llm_ellmer.R
for (s in c("gen_data", "run_eval", "make_figures", "roi")) {
  cat("==>", s, "\n")
  if (system2("Rscript", file.path("R", paste0(s, ".R")), stdout = FALSE) != 0) stop("échec : ", s)
}
cat("OK — résultats dans results/\n")
