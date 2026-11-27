# =============================================================================
# Speaker notes as a stand-alone document. Reads every ::: notes block in
# pkpd_organ_failure_v2.qmd and writes speaker_notes.qmd, rendered to PDF
# (print or tablet), Word (editable) and Markdown (speaker_notes.md). Re-run after editing the deck.
# Slide numbers follow the deck's flat count (slide-number c/t): the deck has no
# YAML-generated title slide, so the first `#` slide is 1; slides marked
# visibility="uncounted" (the backup section) get no number and no clock time.
# =============================================================================
deck <- "pkpd_organ_failure_v2.qmd"
x <- readLines(deck, encoding = "UTF-8", warn = FALSE)
yaml_end <- which(x == "---")[2]
x <- x[(yaml_end + 1):length(x)]

clean_title <- function(h) {
  h <- sub("^#{1,2} ", "", h)
  h <- sub("\\s*\\{[^}]*\\}\\s*$", "", h)
  h <- gsub("\\s*<br>\\s*", " ", h)
  trimws(h)
}

heads <- grep("^#{1,2} ", x)
slides <- lapply(seq_along(heads), function(i) {
  from <- heads[i]
  to <- if (i < length(heads)) heads[i + 1] - 1 else length(x)
  body <- x[from:to]
  open <- grep("^::: notes\\s*$", body)
  notes <- unlist(lapply(open, function(o) {
    close <- o + which(body[(o + 1):length(body)] == ":::")[1]
    c(body[(o + 1):(close - 1)], "")
  }))
  list(title = clean_title(body[1]),
       section = grepl("^# ", body[1]),
       counted = !grepl("uncounted", body[1]),
       builds = sum(grepl("\\.fragment", body)),
       notes = notes)
})

minutes_of <- function(notes) {
  m <- regmatches(notes, regexpr("\\*\\*Say\\*\\* \\(about [0-9.]+ min\\)", notes))
  if (length(m)) as.numeric(gsub("[^0-9.]", "", m[1])) else 0
}

fmt_clock <- function(m) sprintf("%d:%02d", floor(m), round((m %% 1) * 60))

out <- c("---",
         "title: \"Speaker notes\"",
         "subtitle: \"Optimizing antimicrobial therapy in patients with liver and kidney dysfunction\"",
         "author: \"Russell E. Lewis, Pharm.D., FCCP\"",
         "date: today",
         "format:",
         "  typst:",
         "    papersize: a4",
         "    margin: {x: 2cm, y: 2cm}",
         "    fontsize: 11pt",
         "  docx: default",
         "  gfm:",
         "    output-file: speaker_notes.md",
         "---",
         "",
         paste0("Generated from `", deck, "` by `29_speaker_notes.R`; edit the notes in the deck and re-run the script, not this file. ",
                "Slide numbers match the deck's on-screen counter. **Say** is the script to read aloud; ",
                "**Background and if asked** is reference material for questions. The clock is the cumulative time at the end of each slide."),
         "")

n <- 0; clock <- 0
for (s in slides) {
  if (s$counted) n <- n + 1
  mins <- minutes_of(s$notes)
  clock <- clock + mins
  label <- if (s$counted) paste0("Slide ", n) else "Backup, not numbered"
  meta <- c(if (mins > 0) paste0("about ", mins, " min, clock ", fmt_clock(clock)),
            if (s$builds > 0) paste0(s$builds, if (s$builds == 1) " click" else " clicks", " to build"),
            if (s$section) "section divider")
  notes <- s$notes
  notes <- sub("^\\*\\*Say\\*\\* \\(about [0-9.]+ min\\)\\. ", "", notes)
  notes <- sub("^\\*\\*Say\\.\\*\\* ", "", notes)
  notes <- sub("^\\*\\*Background and if asked\\.\\*\\* ", "#### Background and if asked\n\n", notes)
  if (!length(notes)) notes <- "*No notes.*"
  out <- c(out, paste0("## ", label, " · ", s$title), "",
           if (length(meta)) c(paste0("*", paste(meta, collapse = " · "), "*"), ""),
           notes, "")
}

writeLines(out, "speaker_notes.qmd", useBytes = TRUE)
system2("quarto", c("render", "speaker_notes.qmd"))
