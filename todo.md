# TODO

## Als Nächstes

- [ ]  `title:` aus den 23 `folien.qmd` entfernen (17 in `bcd-bausteine-r/w-*`, 5 in `bcd-bausteine-statistik/m-*`, `veranstaltung/einfuehrung`): Den Titel setzt loi-moi in allen Sammlungen aus `block-title` im `_about.yml`, er steht also doppelt. Nur `make preview` braucht ihn noch, ohne `title:` fehlt dort die Titelfolie.
- [ ]  Links in Moodle auf die neuen URLs von loi-moi anpassen (`make check-moodle-links`): R-Folien `c/01-erste-schritte/01-erste-schritte.html`, Zips `01-erste-schritte-projekt.zip`; Einführung `c/01-einfuehrung/01-einfuehrung.html`, Zip `01-einfuehrung-projekt.zip`; Kapitel des Skripts `c/01-m-statistische-daten/01-m-statistische-daten.html`.

## Später

- [ ]  Tabelle in Aufgaben Einzelne Merkmale auf eine Seite, MuLö Verteilungsfunktion
- [ ]  Besseres Beispiel für Diagrammtypen, die Energieträger sind keine Häufigkeitsverteilunge k
- [ ]  Wasserwirtschaftsjahr, [www.enso.info/enso-lexikon/lemma/abflussjahr](https://www.enso.info/enso-lexikon/lemma/abflussjahr), Mail von Marco Noack vom 14.10.2026
- [ ]  Video Normal-Quantil-Plots (Dichtekurven und Normalverteilung) neu aufnehmen: Folie „Idee Normal-Quantil-Plot“ erklärt jetzt die Stetigkeitskorrektur $p_i = (i - 0.5)/n$.
- [ ]  Grafiken in den Aufgaben Kenngrößen (`bcd-bausteine-statistik/m-kenngroessen/aufgaben`) mit R erzeugen statt als SVG/PNG in `_bilder/` (`mittelwert-stange-ue`, `median-funktion-1…9`, `lorenzkurve(-e)`, Lösungen `l-kenngroessen-*.png`), wie beim Skript (Vorbild: `m-zwei-merkmale`).
- [ ]  Aufgabe „Ein erster Plot Schritt für Schritt“ (`bcd-bausteine-r/w-ggplot2/aufgaben/10-erster-plot.qmd`): Im Lösungsblatt von loi-moi stehen die Überschriften „Schritt 1“ bis „Schritt 7“ ohne Inhalt, weil die Schritte nur vorgegebenen Code enthalten (läuft in der Lösung verborgen). Aufgabe so umbauen, dass die Lösung etwas zeigt, oder ohne Überschriften.
- [ ]  Namen in den R-Bausteinen (`bcd-bausteine-r/w-*`) vereinheitlichen, Baustein für Baustein, auch in Aufgaben und Lösungen. Regel: Selbst vergebene Namen (Objekte, Spalten, Dateien) sind deutsch, Vorgaben von R und Fachbegriffe ohne gängige Übersetzung bleiben englisch. Erledigt sind die Folien `w-raeumliche-daten` und die Namen der Skripte, offen sind Objekte und Spalten (z. B. `d_wb_countries`) und Datendateien (z. B. `mastr-data.RData`, `data-lecture.Rdata`).

## Vielleicht irgendwann

- [ ]  Aufgaben als GitHub-Issues statt in `todo.md`: Punkte zu den Bausteinen (Inhalte, Aufgaben) und größere Vorhaben als Issues im jeweiligen Repo, mit `Fixes #…` im Commit schließen. `todo.md` nur noch für kurze Notizen zum Hauptrepo (Makefile, CI), Erledigtes bleibt abgehakt als Dokumentation stehen. Offene Punkte aus `todo.md` übertragen. Gilt auch für die anderen Projekte.
- [ ]  Aufgabe Windenergie (`bcd-bausteine-r/w-raeumliche-daten/aufgaben/10-windenergie-in-deutschland.qmd`): Merkmale klein schreiben. `d_wind` aus `daten/mastr-data.RData` hat große Spaltennamen (`Bundesland`, …), dazu das Skript in `skripte/` anpassen und die Daten neu erzeugen, dann auch die eigenen Spalten (`Betriebsjahr`, `Anzahl`, `Leistung`, …, `laender`) klein. `Bundesland` ist Schlüssel für die Joins mit `laender` und der Karte. Dabei Tippfehler `Betriebjahr` korrigieren.

## Erledigt

- [X]  R-Musterlösungen mit Ausgabe rendern, siehe Issue #11
- [X]  Tabellen in html
- [X]  Aufbau umstellen, siehe `todo-umstellung-aufbau.md`
- [X]  Extension an einer stelle installieren
- [X]  _bcd-setup.R im Projektverzeichnis raus
- [X]  Pre-render-skripte verteilen
- [X]  Lösungen wie in numPDE als `::: {.tinh-solution}`-Block am Ende des `#exr-…`-Divs statt in eigenen `.sol.qmd`-Dateien (35 Stück in `bcd-bausteine-statistik` und `bcd-bausteine-r`). Aufgabenblatt mit `tinh-target: blank`, Lösungsblatt mit `tinh-target: solution` und `tinh-solution-task: title` (Filter `solution-scaffold.lua` der Extension, „Keine Lösung.“ setzt der Filter). Dann vereinfacht sich `assignment_paper_job_do` in `collect-content.R` (Blatt einmal zusammensetzen, Lösungsblatt nur anderer Kopf). Vorher prüfen, ob andere Projekte die Bausteine oder `collect-content.R` mit `.sol.qmd` nutzen.
- [X]  Foliensätze mit loi-moi (Rezept `slides-with-project`: Webfassung in `c/` und Zip in einem Schritt) statt mit den fast gleichen `jobs-on-parts` in `collect-content.R`; ersetzt den zurückgestellten eigenen Job `slides-project`.
  - [X]  `r-folien`: eigenes Quarto-Projekt `lernpfad/r-folien` (`_collection.yml`; `_metadata.yml` auch als `_quarto.yml` im Zip); Affinity-Dateien der Folien in `_source/`, Rohdaten in `_daten-rohdaten/`.
  - [X]  `veranstaltung`: Rezept `slides-with-project`; Affinity-/OmniGraffle-Dateien in `_source/`, Screenshots ohne Leerzeichen umbenannt.
  - [X]  `r-folien-alle`: Rezept `slides-book` (Book, jeder Foliensatz ein Kapitel), `freeze: auto`, `_freeze/` nicht eingecheckt.
- [X]  `statistik-skript` mit loi-moi (Rezept `notes`, Book): Kapitelüberschrift als `block-title`, Teil als `group-title` im `_about.yml` der `m-*`-Bausteine statt `#` in `skript.qmd`; `_bcd-setup.R` und `_bcd-setup.qmd` als Symlinks; Originale in `00-bilder/_orig/`, Affinity-Dateien in `skript/_source/`.
- [X]  Titel aller Bausteine (`m-*`, `w-*`, `veranstaltung/einfuehrung`) als `block-title` im `_about.yml`; `product-title` in `_collection.yml` nur noch für vier Aufgabenblätter, die anders heißen als die Folien.
- [X]  Folien `01-erste-schritte` (`r-folien`): Abstände in der gt-Tabelle viel zu groß. Ähnlich große Zeilenabstände zeigen ausgegebene Dataframes, z. B. in `09-daten-einlesen`. Vermutlich Tabellen-Stil der Extension `hsbo-maba`.
- [X]  `.code-workspace`-Dateien aus einer Vorlage erzeugen: Die 27 gleichen `.code-workspace`-Dateien in `bcd-bausteine-r/w-*/` (und `bausteine/veranstaltung/einfuehrung/folien/`, dort zusätzlich `ruff.enable`) sind von Hand kopiert. Im Oktober 2026 von Hand auf den Stand von `w-erste-schritte/folien` gebracht. Vorbild: Target `copy-templates` im Makefile von `informatik-master_2.0/unterlagen` (Vorlage in `bausteine/00-templates/projekt.code-workspace`). Hier z. B. Vorlage `00-templates/projekt.code-workspace` in `bcd-bausteine-r` und Make-Target, das sie in alle `w-*/folien/` und `w-*/aufgaben/` kopiert. Offen, ob das Target ins Hauptrepo oder ins Submodul gehört.
- [X]  Readme mit Aufbau des Projekts und Anleitung für content.yml, jetziges readme in installation?
- [X]  LaTeX aufräumen (Oktober 2026): Es sind MacTeX (`/Library/TeX/texbin`) und TinyTeX (`~/Library/TinyTeX`) installiert. Quarto nimmt TinyTeX, dort fehlt `xltabular` (in MacTeX vorhanden). Entweder `~/Library/TinyTeX/bin/universal-darwin/tlmgr install xltabular` oder `quarto uninstall tinytex`, damit Quarto MacTeX nimmt. Danach Skript und Aufgaben als PDF rendern (`make render-statistik-skript render-aufgaben`).
