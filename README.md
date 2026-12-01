# Triage de déclarations de sinistre par RAG — 100 % R

Une déclaration en texte libre arrive ; le système retrouve les clauses des conditions générales pertinentes, puis produit une sortie structurée :
garantie, **décision** (couvert / exclu / à vérifier), **clause citée**, priorité, montant, signal « à vérifier ».

> **Tout est synthétique** (34 clauses fictives, 438 déclarations générées). **Le générateur est un LLM simulé** (règles) : les chiffres mesurent le *retrieval* et la mécanique du pipeline, pas la qualité d'un vrai LLM.
> L'adaptateur `ellmer` (`R/llm_ellmer.R`) est fourni et testé sans clé (le type de sortie structurée se construit, l'absence de clé est signalée), mais **jamais exécuté avec une vraie clé**.

## Lancer
`Rscript run_all.R` (≈ 2 min) — génère les données, évalue, trace les figures, calcule le ROI.
Prérequis : R ≥ 4.3 avec `jsonlite`, `ggplot2`, `nnet` (+ `ellmer` pour un vrai LLM). Pas de Python.

## Contenu
| Fichier | Rôle |
|---|---|
| `R/gen_data.R` | conditions générales + déclarations étiquetées (dev 40 % / test 60 %, graine fixée) |
| `R/rag.R` | chunking, index BM25 + TF-IDF faits main (matrices base R), fusion RRF, filtre produit, nettoyage de requête, extraction de champs, génération |
| `R/run_eval.R` | métriques, ablation, baseline `nnet::multinom`, prédiction sélective |
| `R/make_figures.R`, `R/roi.R` | figures ggplot2, ROI illustratif |
| `R/llm_ellmer.R`, `R/test_llm_adapter.R` | vrai LLM via `ellmer` (sortie structurée, garde-fou sur la citation) |
| `shared/` | lexique (stopwords, stemmer) et texte source du corpus synthétique |

## Résultats (jeu de test, n = 262)
- **Retrieval (RRF, filtre produit + nettoyage)** : recall@1 59,9 %, @3 82,4 %, @5 93,5 %, MRR 0,73. BM25 seul fait aussi bien (62,2 % / 82,8 % / 93,5 %) : la fusion n'apporte rien ici.
- **Ablation, recall@1** : RAG naïf 49,2 % → + filtre produit 54,6 % → + nettoyage de requête 53,4 % → les deux 59,9 %.
- **Décision de couverture** : RAG final 75,6 % (naïf : 66,8 %). **La baseline supervisée fait mieux : 91,2 %** (régression multinomiale TF-IDF, 176 sinistres étiquetés, sans citation de clause).
- **Plafond** si un lecteur parfait choisissait la bonne clause dans le top-3 : 82,4 %. C'est une borne, pas un résultat.
- **Prédiction sélective** : seuil choisi sur dev pour 90 % d'exactitude (60 % automatisés). **Sur test, il ne tient pas** : 63,4 % automatisés (166 dossiers) à 84,9 % d'exactitude (25 erreurs). Le seuil est trop agressif ; il faudrait une marge ou un jeu de calibration plus grand.
- **Extraction par règles** : montant exact 98,1 % (les fautes de frappe sur « euros » le font échouer) ; priorité 97,7 % ; signal « à vérifier » rappel 95,5 %, précision 88,4 %.

## Limites à assumer
- Données générées par moi : les déclarations ressemblent aux gabarits ; de vraies déclarations seraient plus bruitées.
- Retrieval lexical uniquement (pas d'embeddings) ; les fautes de frappe pénalisent BM25.
- Le générateur simulé ne sait pas arbitrer entre les clauses récupérées : c'est là qu'un vrai LLM apporte le plus.
- Le filtre produit suppose le contrat connu (réaliste). Le nettoyage de requête a été conçu en regardant des erreurs : biais léger, à refaire sur un jeu neuf.
- ROI : seules l'automatisation et l'erreur sont mesurées ; volume, coûts et temps sont des hypothèses.

## Suite
1. Brancher un vrai LLM (`claude_llm()` sur le top-5) et mesurer sur le même jeu de test.
2. Ajouter des embeddings et un re-ranker (`ragnar` côté R) ; comparer au lexical.
3. Calibrer le seuil de confiance sur un jeu séparé, avec une marge.
