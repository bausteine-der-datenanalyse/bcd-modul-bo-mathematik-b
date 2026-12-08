#!/usr/bin/env Rscript

# Writes a question series for import in Particify (Settings > Import/Export > Import series) from a YAML file, e.g.
# Rscript administration/particify-csv.R bausteine/bcd-bausteine-r/w-posit-assistant/folien/_umfrage/umfrage.yml
# writes umfrage.csv next to it. Format as in Particify's own export: UTF-16LE with BOM, tab separated, fields with
# spaces or newlines in quotes, answers separated by newlines. Correct answers (key richtig) are given as text and must
# be among the answers

input <- commandArgs(trailingOnly = TRUE)[1]
output <- sub("\\.ya?ml$", ".csv", input)

formats <- c(einfach = "CHOICE", mehrfach = "CHOICE", skala = "SCALE", wortwolke = "WORDCLOUD", freitext = "TEXT")

field <- function(x) {
  if (grepl("[[:space:]]", x)) paste0('"', gsub('"', '""', x), '"') else x
}

row <- function(q) {
  stopifnot(all(q$richtig %in% q$antworten))
  options <- switch(q$typ,
    einfach = ,
    mehrfach = paste(q$antworten, collapse = "\n"),
    skala = "AGREEMENT (5)",
    wortwolke = "3",
    freitext = ""
  )
  correct <- paste(q$richtig, collapse = "\n")
  multiple <- if (q$typ == "mehrfach") "true" else "false"
  fields <- c(formats[[q$typ]], q$frage, "", options, correct, multiple, "true", "0")
  paste(vapply(fields, field, character(1)), collapse = "\t")
}

header <- "format\tbody\tadditionalText\toptions\tcorrectOptions\tmultiple\tabstentionsAllowed\tduration"
lines <- c(header, vapply(yaml::read_yaml(input), row, character(1)))
text <- paste0(paste(lines, collapse = "\n"), "\n")
writeBin(c(as.raw(c(0xff, 0xfe)), iconv(text, "UTF-8", "UTF-16LE", toRaw = TRUE)[[1]]), output)
