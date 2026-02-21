# Statistics for SEO

Script R per l'analisi statistica applicata alla SEO e al web marketing. Ogni script corrisponde a un articolo del blog [Statistica e SEO](https://www.gironi.it/blog/).

R scripts for statistical analysis applied to SEO and web marketing. Each script corresponds to a blog post on [Statistica e SEO](https://www.gironi.it/blog/).

---

## Struttura / Structure

### `probability/` — Probabilita
| Script | Articolo / Article |
|--------|-------------------|
| `basic-probability.R` | [Primi passi nella probabilita](https://www.gironi.it/blog/probabilita-permutazioni-e-combinazioni/) |
| `joint-distribution.R` | [Tabelle di contingenza e probabilita condizionata](https://www.gironi.it/blog/tabelle-di-contingenza-e-probabilita-condizionata/) |

### `distributions/discrete/` — Distribuzioni discrete
| Script | Articolo / Article |
|--------|-------------------|
| `poisson.R` | [La distribuzione di Poisson](https://www.gironi.it/blog/la-distribuzione-di-poisson/) |

Vedi anche gli articoli correlati:
- [Distribuzioni discrete: la Binomiale](https://www.gironi.it/blog/distribuzioni-di-probabilita-distribuzioni-discrete-la-binomiale/)
- [La distribuzione geometrica](https://www.gironi.it/blog/la-distribuzione-geometrica/)
- [La distribuzione ipergeometrica](https://www.gironi.it/blog/la-distribuzione-ipergeometrica/)
- [La distribuzione binomiale negativa](https://www.gironi.it/blog/la-distribuzione-binomiale-negativa/)

### `distributions/continuous/` — Distribuzioni continue
| Script | Articolo / Article |
|--------|-------------------|
| `normal-distribution.R` | [La distribuzione normale](https://www.gironi.it/blog/la-distribuzione-normale/) |
| `normal-plot.R` | [Ti sembra normale](https://www.gironi.it/blog/ti-sembra-normale/) |
| `beta-distribution.R` | [La distribuzione Beta spiegata semplice](https://www.gironi.it/blog/la-distribuzione-beta-spiegata-semplice/) |

### `descriptive-statistics/` — Statistica descrittiva
| Script | Articolo / Article |
|--------|-------------------|
| `z-score.R` | [La distribuzione normale](https://www.gironi.it/blog/la-distribuzione-normale/) |
| `boxplot-with-legend.R` | [Statistica descrittiva: misure di posizione](https://www.gironi.it/blog/statistica-descrittiva-misure-di-posizione/) |
| `exploratory-data-analysis.R` | [Statistica descrittiva: misure di variabilita](https://www.gironi.it/blog/misure-di-variabilita-o-dispersione/) |

Vedi anche:
- [I dati: le 4 scale di misura](https://www.gironi.it/blog/i-dati-scale-di-misura/)

### `hypothesis-testing/` — Test delle ipotesi
| Script | Articolo / Article |
|--------|-------------------|
| `confidence-interval.R` | [Intervalli di confidenza](https://www.gironi.it/blog/intervalli-di-confidenza/) |

Vedi anche:
- [Il test delle ipotesi](https://www.gironi.it/blog/il-test-delle-ipotesi/)
- [La distribuzione t e il test delle ipotesi](https://www.gironi.it/blog/la-distribuzione-t-e-il-test-delle-ipotesi/)
- [Il t test per due campioni](https://www.gironi.it/blog/il-t-test-per-due-campioni-testare-una-ipotesi-per-campioni-dipendenti-o-indipendenti/)
- [Il test del chi quadrato](https://www.gironi.it/blog/il-test-del-chi-quadrato/)
- [Test statistici parametrici e non parametrici](https://www.gironi.it/blog/test-statistici-parametrici-e-non-parametrici/)
- [Test non parametrici: il test di Wilcoxon](https://www.gironi.it/blog/il-test-di-wilcoxon/)
- [Guida ai Test Statistici per analisi A/B](https://www.gironi.it/blog/guida-ai-test-statistici-per-analisi-a-b/)

### `regression/` — Regressione
| Script | Articolo / Article |
|--------|-------------------|
| `logistic-regression.R` | [Regressione logistica](https://www.gironi.it/blog/la-regressione-logistica/) |
| `logistic-regression-ggplot.R` | [Regressione logistica](https://www.gironi.it/blog/la-regressione-logistica/) |

Vedi anche:
- [Correlazione e regressione lineare](https://www.gironi.it/blog/regressione-lineare-semplice/)
- [Regressione multipla](https://www.gironi.it/blog/regressione-multipla-spiegata-semplice/)
- [Multicollinearita, eteroschedasticita, autocorrelazione](https://www.gironi.it/blog/multicollinearita-eteroschedasticita-autocorrelazione/)
- [ANOVA](https://www.gironi.it/blog/lanalisi-della-varianza-anova-spiegata-semplice/)

### `bayesian/` — Statistica bayesiana
| Script | Articolo / Article |
|--------|-------------------|
| `bayesian-updating.R` | [Statistica bayesiana: come imparare dai dati](https://www.gironi.it/blog/statistica-bayesiana/) |
| `binomial-prior.R` | [Statistica bayesiana: come imparare dai dati](https://www.gironi.it/blog/statistica-bayesiana/) |
| `generative-model.R` | [Statistica bayesiana: come imparare dai dati](https://www.gironi.it/blog/statistica-bayesiana/) |
| `decision-analysis.R` | [Statistica bayesiana: come imparare dai dati](https://www.gironi.it/blog/statistica-bayesiana/) |
| `beta-conversion-rate.R` | [La distribuzione Beta spiegata semplice](https://www.gironi.it/blog/la-distribuzione-beta-spiegata-semplice/) |

### `time-series/` — Serie temporali
| Script | Articolo / Article |
|--------|-------------------|
| `decomposition-forecast.R` | Decomposizione e forecasting con Holt-Winters |
| `moving-averages.R` | Medie mobili su dati web analytics |

### `seo-analytics/` — SEO e Web Analytics
| Script | Articolo / Article |
|--------|-------------------|
| `google-search-console.R` | Analisi dati Google Search Console con R |
| `google-trends-analysis.R` | Analisi Google Trends con R |
| `correlation-spend-goals.R` | Correlazione tra spesa pubblicitaria e obiettivi |
| `site-regression.R` | Regressione lineare su traffico web |

---

## Come usare / How to use

1. Clona il repository:
   ```bash
   git clone https://github.com/paologir/statistics-for-seo.git
   ```

2. Apri R o RStudio e imposta la working directory:
   ```r
   setwd("path/to/statistics-for-seo")
   ```

3. Installa i pacchetti necessari (se non gia installati):
   ```r
   install.packages(c("ggplot2", "forecast", "moments", "readr", "aod"))
   ```

4. Esegui lo script di tuo interesse:
   ```r
   source("bayesian/bayesian-updating.R")
   ```

Alcuni script richiedono dati propri (file TSV). Consulta i commenti all'inizio di ogni script per il formato atteso.

---

## Percorso didattico consigliato / Suggested learning path

1. **Basi**: `probability/` → `descriptive-statistics/`
2. **Distribuzioni**: `distributions/discrete/` → `distributions/continuous/`
3. **Inferenza**: `hypothesis-testing/` → `regression/`
4. **Avanzato**: `bayesian/` → `time-series/`
5. **Applicazioni SEO**: `seo-analytics/`

---

## Blog

Tutti gli articoli: [gironi.it/blog](https://www.gironi.it/blog/)

Il blog tratta statistica applicata alla SEO con un approccio rigoroso ma accessibile, usando R come strumento principale.

---

## Licenza / License

MIT License. Vedi [LICENSE](LICENSE) per i dettagli.
