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
- `lernpfad/weitere-unterlagen` – sonstiges Material

Aufbau wie im Informatik-Projekt: Ein Quarto-Projekt im Hauptordner (`_quarto.yml`, `_brand/`, `_extensions/`), nur `weitere-unterlagen` (eigenständiges Projekt wie bei den Studierenden, nur `output-dir`) sowie die loi-moi-Sammlungen `aufgaben`, `r-folien`, `r-folien-alle` (ein Book), `statistik-folien`, `statistik-skript` (ein Book) und `veranstaltung` haben ein eigenes `_quarto.yml`. Die übrigen Ordner haben höchstens ein `_metadata.yml` (gilt auch für `c/`). Grundsatz: Einstellungen in den Projektordner, Symlinks nur wo nötig, so wenig Inhalt in den yml-Dateien wie möglich.

- Quarto liest bei jedem Aufruf alle Dateien des Projekts ein, auch beim Rendern eines Unterordners. Daher
  beschränkt `project.render` im Haupt-`_quarto.yml` das Projekt auf die Ordner ohne eigenes `_quarto.yml` – sonst scheitert es
  an `bausteine/` und `statistik-skript/c/` (Include `_bcd-setup.qmd`).
- Bei `aufgaben`, `r-folien`, `r-folien-alle`, `statistik-folien`, `statistik-skript` und `veranstaltung` sind die Symlinks auf Extension und Brand eingecheckt (Ausnahmen im `.gitignore`), bei `r-folien`, `r-folien-alle` und `statistik-folien` auch `_bcd-setup.R`, bei `statistik-skript` `_bcd-setup.R` und `_bcd-setup.qmd`.
- Gerendert wird immer über das Makefile.

Die Ausgabe landet unter demselben Pfad in `__output` (z. B. `__output/lernpfad/r-folien`), die URLs auf GitHub
Pages enthalten also `lernpfad/`.

Grundsatz: Material ist nach Themen geordnet (Bausteine), der Wochenablauf (Agenda, Links) steht nur in Moodle,
nicht im Repo. Hintergrund und offene Schritte in `todo-umstellung-aufbau.md`.

## Bausteine-Architektur (wichtig!)

Inhalte werden nicht direkt in den Projektordnern geschrieben, sondern aus drei externen
"Bausteine"-Repos zusammengesetzt, die als Git-Submodule unter `bausteine/` eingebunden sind
(`bcd-bausteine-statistik`, `bcd-bausteine-montieren`, `bcd-bausteine-r`).

Jedes Quarto-Projekt außer `aufgaben`, `r-folien`, `r-folien-alle`, `statistik-folien`, `statistik-skript` und `veranstaltung` (loi-moi, siehe unten) hat eine `content.yml`, die als Job-Pipeline für `bausteine/bcd-bausteine-montieren/collect-content.R` dient: Sie kopiert/transformiert Dateien aus den Bausteine-Repos in einen lokalen Zielordner, standardmäßig `c/` (siehe `target-folder` in `content.yml`).

Aufgerufen wird `collect-content.R` nur über das Makefile: Jedes Target `render-<ordner>` führt es im Projektordner aus und ruft dann `quarto render` auf. Kein `pre-render` in den `_quarto.yml` (außer bei loi-moi).

**`c/` (bzw. der in `target-folder` angegebene Ordner) wird bei jedem Lauf von
`collect-content.R` geleert und neu befüllt – niemals direkt darin editieren.** Inhaltliche
Änderungen gehören entweder in die Quelle im jeweiligen `bausteine/*`-Submodul oder in die
`content.yml`, die den Kopiervorgang steuert.

Was nur zu dieser Veranstaltung gehört (Einführung, …), liegt in `bausteine/veranstaltung` (normaler Ordner, kein
Submodul), aufgebaut wie die BCD-Bausteine: `einfuehrung/folien/` mit `folien.qmd`, `folien.code-workspace`,
`bilder/`, `daten/`, `skripte/`. `lernpfad/` enthält damit nur noch, was zusammensetzt.

Pfade in `content.yml` (`parts`, `deploy-folder`, `${project-folder}`) sind relativ zum Repo-Root, einfache
Dateinamen bei `copy` (z. B. `_metadata.yml`) relativ zum Projektordner. Der `copy`-Job kopiert Ordner
**nicht rekursiv**, nur die Dateien direkt darin.

## loi-moi (`aufgaben`, `r-folien`, `r-folien-alle`, `statistik-folien`, `statistik-skript`, `veranstaltung`)

`lernpfad/aufgaben`, `lernpfad/r-folien`, `lernpfad/r-folien-alle`, `lernpfad/statistik-folien`, `lernpfad/statistik-skript` und `lernpfad/veranstaltung` werden statt mit `collect-content.R` mit der Extension loi-moi zusammengesetzt (Repo `matthiasbaitsch/quarto-loi-moi`, lokal `~/sciebo/lehrveranstaltungen/quarto-loi-moi`, hier unter `_extensions/matthiasbaitsch/loimoi`). Der Pre-Render im `_quarto.yml` der Sammlung legt laut `_collection.yml` (Rezept, `products` mit den Bausteinen) je Produkt einen Ordner `c/NN-name/` an. Gerendert wird mit `quarto render lernpfad/<sammlung>` (`make render-aufgaben`, `make render-r-folien`, `make render-r-folien-alle`, `make render-statistik-folien`, `make render-statistik-skript`, `make render-veranstaltung`).

- `aufgaben`: Rezept `exercises-with-project` (Aufgabenblatt, Lösung, Vorschau, Zip).
- `r-folien`: Rezept `slides-with-project`, je Foliensatz HTML und `NN-name-projekt.zip`. Was ins Zip kommt, steht unter `add` in `_collection.yml` (`./` relativ zur Sammlung, `/` relativ zu `bausteine/`). Das PDF erzeugt `make render-decktape`. Mit `freeze: auto` liegen die Ergebnisse in `_freeze/`.
- `r-folien-alle`: Rezept `slides-book`, ein Book mit jedem Foliensatz als Kapitel (Produkte wie in `r-folien`, Produkttitel als Kapiteltitel, Überschriften eine Ebene tiefer, Pausen entfernt). Die Kapitelliste schreibt loi-moi nach `c/_chapters.yml` (per `metadata-files` im `_quarto.yml`), mit `freeze: auto` liegen die Ergebnisse in `_freeze/`.
- `statistik-folien`: Rezept `slides`, je `m-*`-Baustein ein PDF (Typst). Die Folien nutzen Bilder und Daten des Skripts über Symlinks in `folien/` (`00-bilder → ../skript/00-bilder`, `01-daten → ../skript/01-daten`); loi-moi folgt ihnen und kopiert den Inhalt. `_bcd-setup.R` findet `rprojroot::has_file` über den Symlink in der Sammlung. Mit `freeze: auto` liegen die Ergebnisse in `_freeze/`.
- `statistik-skript`: Rezept `notes`, ein Book mit dem Skript jedes `m-*`-Bausteins als Kapitel; Kapitelüberschrift aus dem Titel des Bausteins, die Teile aus dessen `group-title`, `index.qmd` und `literatur.qmd` aus der Sammlung. `bibliography` zeigt direkt in `bcd-bausteine-statistik`. Mit `freeze: auto` liegen die Ergebnisse in `_freeze/`.
- `veranstaltung`: wie `r-folien` (Rezept `slides-with-project`), Bausteine aus `bausteine/veranstaltung`, ohne PDF. Titel `Mathematik B`, weil das Rezept ihn als Titel der Folien setzt.
- Titel der Produkte als `block-title` im `_about.yml` des Bausteins (`m-*`, `w-*`, `veranstaltung/einfuehrung`), bei `m-*` auch `group-title` (Teil im Skript); `product-title` in `_collection.yml` nur, wo ein Produkt anders heißt (vier Aufgabenblätter). `aufgaben` setzt `full-title: "${product-title}"`, damit die Blätter den Titel der Gruppe nicht im Titel und im Dateinamen tragen.
- In den Bausteinen kommen Dateien und Ordner mit `_` am Anfang nicht ins Projekt der Studierenden (z. B. `_source/` mit den Affinity-Dateien, `_daten-rohdaten/`).
- Linkseiten für Lehrende mit `make write-teacher-link-pages`, Extension aktualisieren mit `make update-extension`.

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
- `r-folien-alle` nutzt ebenfalls `tinh-notes-html` (PDF vorerst weggelassen), `weitere-unterlagen` nutzt die Extension nicht.

## Befehle

```bash
make render           # rendert alle Projekte (render-<ordner>, z. B. render-r-folien, render-aufgaben, …),
                      # jeweils erst collect-content.R (füllt c/, legt Symlinks an), dann quarto render;
                      # loi-moi-Sammlungen nur quarto render (loi-moi als Pre-Render)
make render-decktape   # Folien (r-folien) per decktape als PDF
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

`.github/workflows/build.yaml` (Job `render`) ruft `make publish` auf (`render` und `render-decktape`, dafür
wird decktape installiert) und lädt `__output` als Pages-Artifact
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
  und Hilfsfunktionen in `01-daten/<name>.R` (per `source()` im ersten Chunk), der Plot-Code selbst in Chunks im
  qmd (Vorbild: `m-zwei-merkmale`).
- Sonstige Bilder als SVG in `00-bilder/`.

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
