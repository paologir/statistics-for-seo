#!/usr/bin/env Rscript

# ===============================================
# Google Trends Analysis Script
# ===============================================

# Carico le librerie necessarie
cat("\033[32m📦 Caricamento librerie...\033[0m\n")
library(gtrendsR)

# Funzioni helper per output formattato
print_header <- function(title) {
  cat("\n\033[1m\033[36m", paste(rep("=", 50), collapse = ""), "\033[0m\n")
  cat("\033[1m\033[36m", title, "\033[0m\n")
  cat("\033[1m\033[36m", paste(rep("=", 50), collapse = ""), "\033[0m\n\n")
}

print_section <- function(title) {
  cat("\n\033[33m📊", title, "\033[0m\n")
  cat("\033[33m", paste(rep("-", 40), collapse = ""), "\033[0m\n")
}

print_success <- function(message) {
  cat("\033[32m✅", message, "\033[0m\n")
}

print_info <- function(message) {
  cat("\033[34mℹ️", message, "\033[0m\n")
}

print_header("Google Trends Analysis Script")

# Apertura connessione stdin
input_con <- file("stdin")
open(input_con)

# Funzione per validare date
validate_date <- function(date_string) {
  tryCatch(
    {
      as.Date(date_string)
      return(TRUE)
    },
    error = function(e) {
      return(FALSE)
    }
  )
}

# Richiesta termini di ricerca
print_section("Configurazione termini di ricerca")
cat("🔍 Inserisci i termini di ricerca separati da virgola: ")
search_terms <- readLines(input_con, n = 1)
search_terms <- trimws(unlist(strsplit(search_terms, ",")))

print_info(paste("Termini di ricerca inseriti:", paste(search_terms, collapse = ", ")))

# Richiesta paese (default Italia)
print_section("Configurazione paese")
cat("🌍 Inserisci il codice paese (es. IT per Italia, US per Stati Uniti) - premi INVIO per usare IT: ")
country_code <- readLines(input_con, n = 1)
if (country_code == "") {
  country_code <- "IT"
}

print_info(paste("Paese impostato:", country_code))

# Richiesta periodo (default ultimi 5 anni)
print_section("Configurazione periodo")
cat("📅 Inserisci il periodo nel formato YYYY-MM-DD YYYY-MM-DD (es. 2019-01-01 2024-01-01) - premi INVIO per ultimi 5 anni: ")
date_range <- readLines(input_con, n = 1)

if (date_range == "") {
  # Default: ultimi 5 anni
  end_date <- Sys.Date()
  start_date <- end_date - 365 * 5
  date_range <- paste(format(start_date, "%Y-%m-%d"), format(end_date, "%Y-%m-%d"))
}

date_parts <- trimws(unlist(strsplit(date_range, " ")))
if (length(date_parts) == 2 && validate_date(date_parts[1]) && validate_date(date_parts[2])) {
  start_date <- as.Date(date_parts[1])
  end_date <- as.Date(date_parts[2])
  print_info(paste("Periodo impostato:", start_date, "a", end_date))
} else {
  cat("\033[31m❌ Formato data non valido. Usa YYYY-MM-DD YYYY-MM-DD\033[0m\n")
  stop("Formato data non valido")
}

# Richiesta categoria (default 0 = Tutte le categorie)
print_section("Configurazione categoria")
cat("🏷️ Inserisci la categoria Google (0 = Tutte le categorie) - premi INVIO per usare 0: ")
category <- readLines(input_con, n = 1)
if (category == "") {
  category <- 0
} else {
  category <- as.numeric(category)
}

print_info(paste("Categoria impostata:", category))

# Richiesta directory di output (default /tmp)
print_section("Configurazione directory di output")
cat("📂 Inserisci la directory di output (premi INVIO per usare /tmp): ")
output_basedir <- readLines(input_con, n = 1)
if (output_basedir == "") {
  output_basedir <- "/tmp"
}

# Rimuovi slash finale se presente
output_basedir <- sub("/$", "", output_basedir)

# Verifica se la directory esiste, altrimenti chiedi se crearla
if (!dir.exists(output_basedir)) {
  cat(paste0("⚠️  La directory '", output_basedir, "' non esiste. Vuoi crearla? (s/N): "))
  create_dir <- readLines(input_con, n = 1)
  if (tolower(create_dir) == "s" || tolower(create_dir) == "si") {
    dir.create(output_basedir, recursive = TRUE, showWarnings = FALSE)
    if (!dir.exists(output_basedir)) {
      cat("\033[31m❌ Impossibile creare la directory. Uso /tmp come fallback.\033[0m\n")
      output_basedir <- "/tmp"
    } else {
      print_success(paste("Directory creata:", output_basedir))
    }
  } else {
    cat("\033[33m⚠️  Uso /tmp come fallback.\033[0m\n")
    output_basedir <- "/tmp"
  }
}

print_info(paste("Directory di output impostata:", output_basedir))

print_section("Estrazione dati da Google Trends")
cat("🔄 Estrazione dati in corso...\n")

# Effettua la ricerca
tryCatch(
  {
    gtrends_data <- gtrends(
      keyword = search_terms,
      geo = country_code,
      time = paste0(start_date, " ", end_date),
      category = category
    )

    print_success("Dati estratti con successo da Google Trends!")
  },
  error = function(e) {
    cat("\033[31m❌ Errore nell'estrazione dei dati da Google Trends:\033[0m\n")
    cat("   ", e$message, "\n")
    stop("Impossibile ottenere dati da Google Trends")
  }
)

# Estrazione dati principali
interest_over_time <- gtrends_data$interest_over_time
interest_by_country <- gtrends_data$interest_by_country
interest_by_region <- gtrends_data$interest_by_region
interest_by_dma <- gtrends_data$interest_by_dma
related_queries <- gtrends_data$related_queries
related_topics <- gtrends_data$related_topics

# Visualizzazione dati principali
print_section("Dati raccolti da Google Trends")

# Creazione directory report
# Creazione directory report
report_dir <- paste0(output_basedir, "/gtrends_report_", format(Sys.time(), "%Y%m%d_%H%M%S"))
dir.create(report_dir, showWarnings = FALSE)

if (nrow(interest_over_time) > 0) {
  print(interest_over_time)

  # Grafico dell'interesse nel tempo
  print_section("Grafico: Interesse nel tempo")

  # Creazione del grafico base
  png_file <- paste0(report_dir, "/gtrends_grafico_tempo.png")
  png(png_file, width = 1200, height = 800, res = 100)

  plot(interest_over_time$date,
    interest_over_time$hits,
    type = "l",
    main = paste("Interesse per", paste(search_terms, collapse = ", ")),
    xlab = "Data",
    ylab = "Interesse",
    col = "blue",
    lwd = 2
  )

  # Se abbiamo più termini di ricerca, aggiungiamo linee diverse per ciascuno
  if (length(search_terms) > 1) {
    for (i in 1:length(search_terms)) {
      subset_data <- subset(interest_over_time, keyword == search_terms[i])
      if (nrow(subset_data) > 0) {
        lines(subset_data$date,
          subset_data$hits,
          col = rainbow(length(search_terms))[i],
          lwd = 2,
          type = "l"
        )
      }
    }

    # Aggiungi legenda
    legend("topright",
      legend = search_terms,
      col = rainbow(length(search_terms)),
      lty = 1,
      lwd = 2,
      cex = 0.8
    )
  } else {
    # Aggiungiamo una legenda anche per un singolo termine
    legend("topright",
      legend = search_terms[1],
      col = "blue",
      lty = 1,
      lwd = 2,
      cex = 0.8
    )
  }

  dev.off()
  print_success(paste("Grafico salvato:", png_file))
}

# Dati geografici (se disponibili)
print_section("Dati geografici")
if (!is.null(interest_by_country) && nrow(interest_by_country) > 0) {
  print_info("Dati per paese:")
  print(interest_by_country)
}

if (!is.null(interest_by_region) && nrow(interest_by_region) > 0) {
  print_info("Dati per regione:")
  print(interest_by_region)
}

if (!is.null(interest_by_dma) && nrow(interest_by_dma) > 0) {
  print_info("Dati per area metropolitana:")
  print(interest_by_dma)
}

# Salvataggio dati in CSV
print_section("Salvataggio dati in CSV")

write.csv(interest_over_time, paste0(report_dir, "/gtrends_interesse_tempo.csv"), row.names = FALSE)
print_success(paste("Dati interesse nel tempo salvati:", paste0(report_dir, "/gtrends_interesse_tempo.csv")))

if (!is.null(interest_by_country) && nrow(interest_by_country) > 0) {
  write.csv(interest_by_country, paste0(report_dir, "/gtrends_interesse_paese.csv"), row.names = FALSE)
  print_success(paste("Dati per paese salvati:", paste0(report_dir, "/gtrends_interesse_paese.csv")))
}

if (!is.null(interest_by_region) && nrow(interest_by_region) > 0) {
  write.csv(interest_by_region, paste0(report_dir, "/gtrends_interesse_regione.csv"), row.names = FALSE)
  print_success(paste("Dati per regione salvati:", paste0(report_dir, "/gtrends_interesse_regione.csv")))
}

if (!is.null(interest_by_dma) && nrow(interest_by_dma) > 0) {
  write.csv(interest_by_dma, paste0(report_dir, "/gtrends_interesse_dma.csv"), row.names = FALSE)
  print_success(paste("Dati per area metropolitana salvati:", paste0(report_dir, "/gtrends_interesse_dma.csv")))
}

if (!is.null(related_queries) && length(related_queries) > 0) {
  write.csv(related_queries, paste0(report_dir, "/gtrends_ricerche_correlate.csv"), row.names = FALSE)
  print_success(paste("Ricerche correlate salvate:", paste0(report_dir, "/gtrends_ricerche_correlate.csv")))
}

if (!is.null(related_topics) && length(related_topics) > 0) {
  write.csv(related_topics, paste0(report_dir, "/gtrends_argomenti_correlati.csv"), row.names = FALSE)
  print_success(paste("Argomenti correlati salvati:", paste0(report_dir, "/gtrends_argomenti_correlati.csv")))
}

print_header("Elaborazione completata")
cat("\033[32m✅ Tutti i dati sono stati estratti e salvati nella directory:\033[0m\n")
cat("\033[1m", report_dir, "\033[0m\n\n")

print_info("Lo script ha completato l'estrazione dei dati da Google Trends.")
print_info("Puoi trovare tutti i file CSV generati nella directory sopra indicata.")

# Chiusura connessione
close(input_con)
