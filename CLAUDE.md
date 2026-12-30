# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Projektüberblick

Lehrmaterial für das Modul "Mathematik B" (Statistik und Datenanalyse) im Master-Studiengang
Bauingenieurwesen/Umweltingenieurwesen der Fachhochschule Bochum, erstellt mit
[Quarto](https://quarto.org/) und R. Veröffentlichung erfolgt automatisch auf GitHub Pages beim Push
auf `main`. Sieben Teile in `lernpfad/` (wie im Informatik-Projekt), benannt nach dem Muster `<quelle>-<art>`:

- `lernpfad/statistik-skript` – Skript Statistik (HTML + PDF)
- `lernpfad/statistik-folien` – Folien Statistik (PDF mit `tinh-slides-typst`)
- `lernpfad/aufgaben` – Aufgabenblätter (HTML + PDF)
- `lernpfad/r-folien` – R-Folien, einzeln und als Zip
- `lernpfad/r-folien-alle` – Gesamtfassung der R-Folien (HTML)
- `lernpfad/veranstaltung` – Folien, die nur zu dieser Veranstaltung gehören (Einführung, …), einzeln und als Zip
- `weitere-unterlagen` – drei Zips zum Herunterladen (Schreiben und Präsentieren mit Quarto, Mathematica-App zu Dichtekurven), kein Ordner in `lernpfad/`: `make render-weitere-unterlagen` packt die Dateien direkt aus den Bausteinen nach `__output/lernpfad/weitere-unterlagen/c/`

Im Hauptordner liegen `_brand/`, `_extensions/` und ein `_quarto.yml`, das nur noch für `make preview` (Dateien in `bausteine/veranstaltung`) gebraucht wird. Jede Sammlung in `lernpfad/` ist ein eigenes Quarto-Projekt (loi-moi, siehe unten), `r-folien-alle` und `statistik-skript` als Book. Grundsatz: Einstellungen in den Projektordner, Symlinks nur wo nötig, so wenig Inhalt in den yml-Dateien wie möglich.

- Quarto liest bei jedem Aufruf alle Dateien des Projekts ein, auch beim Rendern eines Unterordners. Daher
  beschränkt `project.render` im Haupt-`_quarto.yml` das Projekt auf `bausteine/veranstaltung/` – sonst scheitert es
  an `bausteine/` und `statistik-skript/c/` (Include `_bcd-setup.qmd`).
- In allen Sammlungen sind die Symlinks auf Extension und Brand eingecheckt, bei `r-folien`, `r-folien-alle` und `statistik-folien` auch `_bcd-setup.R`, bei `statistik-skript` `_bcd-setup.R` und `_bcd-setup.qmd`.
- Gerendert wird immer über das Makefile.

Die Ausgabe landet unter demselben Pfad in `__output` (z. B. `__output/lernpfad/r-folien`), die URLs auf GitHub
Pages enthalten also `lernpfad/`.

Grundsatz: Material ist nach Themen geordnet (Bausteine), der Wochenablauf (Agenda, Links) steht nur in Moodle,
nicht im Repo. Hintergrund und offene Schritte in `todo-umstellung-aufbau.md`.

## Bausteine-Architektur (wichtig!)

Inhalte werden nicht in den Sammlungen geschrieben, sondern in den "Bausteine"-Repos, die als Git-Submodule unter `bausteine/` eingebunden sind (`bcd-bausteine-statistik`, `bcd-bausteine-r`). loi-moi setzt sie beim Rendern zusammen (siehe unten).

**`c/` jeder Sammlung wird bei jedem Rendern von loi-moi geleert und neu befüllt – niemals direkt darin editieren.** Inhaltliche Änderungen gehören in die Quelle im jeweiligen `bausteine/*`-Submodul, Auswahl und Reihenfolge in die `_collection.yml` der Sammlung.

Was nur zu dieser Veranstaltung gehört (Einführung, …), liegt in `bausteine/veranstaltung` (normaler Ordner, kein
Submodul), aufgebaut wie die BCD-Bausteine: `einfuehrung/folien/` mit `folien.qmd`, `folien.code-workspace`,
`bilder/`, `daten/`, `skripte/`. `lernpfad/` enthält damit nur noch, was zusammensetzt.

## loi-moi (alle Sammlungen in `lernpfad/`)

`lernpfad/aufgaben`, `lernpfad/r-folien`, `lernpfad/r-folien-alle`, `lernpfad/statistik-folien`, `lernpfad/statistik-skript` und `lernpfad/veranstaltung` werden mit der Extension loi-moi zusammengesetzt (Repo `matthiasbaitsch/quarto-loi-moi`, lokal `~/sciebo/lehrveranstaltungen/quarto-loi-moi`, hier unter `_extensions/matthiasbaitsch/loimoi`). Der Pre-Render im `_quarto.yml` der Sammlung legt laut `_collection.yml` (Rezept, `products` mit den Bausteinen) je Produkt einen Ordner `c/NN-name/` an. Gerendert wird mit `quarto render lernpfad/<sammlung>` (`make render-aufgaben`, `make render-r-folien`, `make render-r-folien-alle`, `make render-statistik-folien`, `make render-statistik-skript`, `make render-veranstaltung`).

- `aufgaben`: Rezept `exercises-with-project` (Aufgabenblatt, Lösung, Vorschau, Zip).
- `r-folien`: Rezept `slides-with-project`, je Foliensatz HTML und `NN-name-projekt.zip`. Was ins Zip kommt, steht unter `add` in `_collection.yml` (`./` relativ zur Sammlung, `/` relativ zu `bausteine/`). Mit `pdf: true` erzeugt loi-moi auch die PDFs mit decktape (Post-Render im `_quarto.yml`) und setzt den Link darauf, aber nur, wenn die ganze Sammlung gerendert wird, nicht bei einer einzelnen Datei oder der Vorschau. Mit `freeze: auto` liegen die Ergebnisse in `_freeze/`.
- `r-folien-alle`: Rezept `slides-book`, ein Book mit jedem Foliensatz als Kapitel (Produkte wie in `r-folien`, Produkttitel als Kapiteltitel, Überschriften eine Ebene tiefer, Pausen entfernt). Die Kapitelliste schreibt loi-moi nach `c/_chapters.yml` (per `metadata-files` im `_quarto.yml`), mit `freeze: auto` liegen die Ergebnisse in `_freeze/`.
- `statistik-folien`: Rezept `slides`, je `m-*`-Baustein ein PDF (Typst). Die Folien nutzen Bilder und Daten des Skripts über Symlinks in `folien/` (`bilder → ../skript/bilder`, `daten → ../skript/daten`); loi-moi folgt ihnen und kopiert den Inhalt. `_bcd-setup.R` findet `rprojroot::has_file` über den Symlink in der Sammlung. Mit `freeze: auto` liegen die Ergebnisse in `_freeze/`.
- `statistik-skript`: Rezept `notes`, ein Book mit dem Skript jedes `m-*`-Bausteins als Kapitel; Kapitelüberschrift aus dem Titel des Bausteins, die Teile aus dessen `group-title`, `index.qmd` und `literatur.qmd` aus der Sammlung. `bibliography` zeigt direkt in `bcd-bausteine-statistik`. Mit `freeze: auto` liegen die Ergebnisse in `_freeze/`.
- `veranstaltung`: wie `r-folien` (Rezept `slides-with-project`), Bausteine aus `bausteine/veranstaltung`, ohne PDF. Titel `Mathematik B`, weil das Rezept ihn als Titel der Folien setzt.
- Titel der Produkte als `block-title` im `_about.yml` des Bausteins (`m-*`, `w-*`, `veranstaltung/einfuehrung`), bei `m-*` auch `group-title` (Teil im Skript); `product-title` in `_collection.yml` nur, wo ein Produkt anders heißt (vier Aufgabenblätter). `aufgaben` setzt `full-title: "${product-title}"`, damit die Blätter den Titel der Gruppe nicht im Titel und im Dateinamen tragen.
- In den Bausteinen kommen Dateien und Ordner mit `_` am Anfang nicht ins Projekt der Studierenden (z. B. `_source/` mit den Affinity-Dateien, `_daten-rohdaten/`).
- Linkseiten für Lehrende mit `make write-teacher-link-pages`, Extension aktualisieren mit `make update-extension`.

## Studienarbeiten

`studienarbeit/pool/` enthält ein `.qmd` pro Thema (Titel, Betreuende und Literatur im Kopf), `studienarbeit/template.qmd` den gemeinsamen Rahmen. Je Jahrgang ein Ordner in `lernpfad/studienarbeiten/` (z. B. `2027`) mit den Themen und Terminen in `_term-papers.yml`. Zusammengesetzt vom Skript `term-papers.ts` von loi-moi, ohne Rezept und `_collection.yml`; beschrieben in dessen `SPEC.md`. Dabei entsteht auch `c/overview.html`, die Themenliste mit Links zum Einfügen in Moodle, und `c/short-list.txt`, dieselbe Liste als Text für die Tabelle zum Eintragen (Nachname aus `betreuende-kurz` im Thema). Gerendert mit `make render-studienarbeiten`, nicht Teil von `make render`, solange die Termine nicht feststehen.

## Quarto-Extension `tinh` und Brand

`lernpfad/veranstaltung` und `lernpfad/r-folien` nutzen die neutrale Extension `tinh-slides` (Repo
`matthiasbaitsch/quarto-tinh`, lokal `~/sciebo/lehrveranstaltungen/quarto-tinh`) mit dem Format
`tinh-slides-revealjs`. Sie enthält das gemeinsame Aussehen der Folien (auch für Informatik und die BCD-Bausteine),
z. B. die Klassen `.neuerbegriff`, `.ja`/`.nein`, `.up*`/`.down*`, `.framed`, `.raw`. Hintergrund und offene
Schritte in `todo-quarto-extension-2.md` (löst `hsbo-maba` ab).

- Was HSBO ausmacht (Logos, Farben), kommt wie in numPDE aus der Brand der Hochschule Bochum
  ([hsbo-brand](https://github.com/matthiasbaitsch/hsbo-brand)), eingebunden in `_brand/` im Hauptordner und
  zusammen mit der Extension aktualisiert durch `make update-extension` – nicht von Hand bearbeiten. Das Logo im
  Querformat auf den Aufgabenblättern ist in `lernpfad/aufgaben/_metadata.yml` eingestellt.
- Die Extension liegt einmal unter `_extensions/` im Hauptordner (eingecheckt). Bei `r-folien` und `veranstaltung` kopiert `add` in `_collection.yml` sie zusätzlich in jedes Zip (Ordner rekursiv), damit Studierende lokal rendern können, ebenso die Brand als `_brand/` und das `_metadata.yml` der Sammlung als `_quarto.yml`. `tinh-slides` braucht dabei auch `tinh-macros` und `tinh-common`.
- Stiländerungen nur im Extension-Repo, dort Version erhöhen, pushen, dann hier `make update-extension`.
- `statistik-skript` nutzt `tinh-notes-html`/`tinh-notes-pdf` (ebenfalls mit HSBO-Brand), `aufgaben` nutzt
  `tinh-assignments-html`/`tinh-assignments-typst`. Darin stecken CSS, LaTeX-Präambel und die Befehle
  (`neuerbegriff`, `ja`, `nein`, Umgebung `beispiel`), früher `bcd-style-notes.css` und `_bcd-setup.tex`.
- `r-folien-alle` nutzt ebenfalls `tinh-notes-html` (PDF vorerst weggelassen).

## Befehle

```bash
make render           # rendert alle Sammlungen (render-<sammlung>, z. B. render-r-folien, render-aufgaben, …)
                      # mit quarto render (loi-moi als Pre-Render), packt die Zips von weitere-unterlagen
make preview FILE=bausteine/…/folien/folien.qmd  # Vorschau einer Datei in bausteine/ im Format ihres Ordners
                      # (in VS Code Cmd+Shift+B, .vscode/tasks.json)
make snapshot          # PDFs (Folien, Skript, Aufgaben) nach __snapshot/<projekt>, diff-snapshot zum Vergleich
make quick-snapshot    # nur das Nötige rendern (Skript parallel), dann snapshot
make update-extension  # Extension quarto-tinh im Hauptordner und in den Submodulen statistik und r aktualisieren
make clean             # entfernt __output sowie alle generierten c/, .quarto, _bcd-setup.* etc.
make update-from-github  # git pull + Submodule aktualisieren
make bootstrap         # installiert R-Paketabhängigkeiten (aus DESCRIPTION)
```

Einzelnes Projekt rendern:

```bash
make render-statistik-skript
make render-r-folien-alle
```

R-Pakete werden über `DESCRIPTION` (Paketname `bcdstatistik`) verwaltet:

```r
remotes::install_deps(upgrade = "always")
```

R-Lint-Konfiguration liegt in `.lintr` (Zeilenlänge 120, Einrückung 2).

## CI

`.github/workflows/build.yaml` (Job `render`) ruft `make publish` auf (dafür
wird decktape installiert und die Sandbox von Chrome erlaubt) und lädt `__output` als Pages-Artifact
hoch; der Job `deploy` published anschließend auf GitHub Pages. Das Makefile ist damit die
maßgebliche Quelle für den Renderprozess – Änderungen am Ablauf gehören dort hin, nicht in den
Workflow.

## Bekannte Stolpersteine

- Codeblöcke, die per `{{< include datei.csv >}}` Rohdateien unverändert anzeigen sollen, müssen
  `{.raw}` (Klasse) statt `{raw}` (Engine) verwenden – sonst meldet `knitr` "Unknown language
  engine 'raw'".

## Umstellung altes LaTeX-Skript → Quarto

Das alte LaTeX-Skript liegt in `/Users/maba/sciebo/mathematik-fbb/mathematik-b/01-skript.old` (Kapitel
`NN-name/01-k-name.tex`). Kapitel werden nach und nach zu Modulen `m-<name>/skript/skript.qmd` in
`bausteine/bcd-bausteine-statistik` umgestellt (Formatierung siehe dort `style.md`). Dabei gilt:

- Text neben Bild (`\mbildmittext`, `minipage` usw.) wird untereinander gesetzt – Bild neben Text funktioniert in
  Quarto nicht gut.
- Mit R erstellte Grafiken (`00-pics-r/00-R/*.R`) werden als R-Code in das qmd übernommen, nicht als Bild: Daten
  und Hilfsfunktionen in `daten/<name>.R` (per `source()` im ersten Chunk), der Plot-Code selbst in Chunks im
  qmd (Vorbild: `m-zwei-merkmale`).
- Sonstige Bilder als SVG in `bilder/`.

## Verwandtes Projekt

Die Vorlesung **Informatik Master Bauingenieurwesen** (OOP mit C#) unter
`~/sciebo/lehrveranstaltungen/informatik-master_2.0/unterlagen` ist ebenfalls auf Quarto umgestellt. Gleiches
Grundmuster (Bausteine → Skript setzt zusammen → Quarto rendert → GitHub Pages), aber andere Umsetzung: Bausteine
direkt im Repo statt als Submodule, Zusammensetzen per Julia statt R, eine zentrale `_quarto.yml`, CI ruft die
Render-Schritte selbst auf statt des Makefiles. Bei Fragen zu Vergleich oder Angleichung dort nachsehen.

## Hinweise zur Zusammenarbeit

- Notizen und Erinnerungen gehören in diese Datei (`CLAUDE.md`)
- Kein Memory-Verzeichnis anlegen – weder im Projekt noch anderswo. Das eingebaute auto-memory-System nicht verwenden.

## Arbeitshinweise für Claude

- Auf Fragen („wie geht das besser?", „wie soll ich X nennen?") nur erklären – Code erst ändern, wenn der Nutzer
  ausdrücklich darum bittet oder eine konkret vorgeschlagene Änderung bestätigt. Das gilt auch, wenn die Frage
  Unzufriedenheit ausdrückt („das ist doch Fummelei").
- Als Dezimaltrennzeichen wird bewusst der Punkt verwendet (in Folien, Grafiken und Inline-Ausgaben). Fehlende
  Dezimalkommas nicht als Fehler melden, keine `decimal.mark = ","`-Umstellung vorschlagen.
- In Formeln werden mathematische Objekte, die mit Text beschrieben werden, bewusst durchgehend in Hochkommas
  gesetzt (`\text{'Summe der blauen Flächen'}`). Nicht als Fehler melden, nicht durch „…“ ersetzen.
- Beim Gegenlesen von Folien nur Inhalt, Text und sichtbares Ergebnis prüfen. Keine ungefragten Nebenprüfungen wie
  das Nachschlagen von CSS-Klassen in `style.scss` – selbst gesetzte Klassen/Styles als gewollt annehmen.
- Nicht rendern (kein `make render-…`, kein `quarto render`), das macht der Nutzer selbst, weil es lange dauert. Nur rendern, wenn er ausdrücklich darum bittet.

## CLAUDE.md

Behavioral guidelines to reduce common LLM coding mistakes. Merge with project-specific instructions as needed.

**Tradeoff:** These guidelines bias toward caution over speed. For trivial tasks, use judgment.

### 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:
- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

### 2. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

### 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:
- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:
- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

### 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:
- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

For multi-step tasks, state a brief plan:
```
1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]
```

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.
