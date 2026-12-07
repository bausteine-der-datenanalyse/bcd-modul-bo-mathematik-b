# Modul Mathematik B

Lehrmaterial für das Modul "Mathematik B" (Statistik und Datenanalyse), erstellt mit
[Quarto](https://quarto.org/) und R.

Dokumente auf GitHub-Pages:

- [Skript Grundlagen der Statistik (html)](https://bausteine-der-datenanalyse.github.io/bcd-modul-bo-mathematik-b/lernpfad/statistik-skript/index.html)

- [Skript Grundlagen der Statistik (pdf)](https://bausteine-der-datenanalyse.github.io/bcd-modul-bo-mathematik-b/lernpfad/statistik-skript/skript-mathematik-b.pdf)

- [Folien zu R (html)](https://bausteine-der-datenanalyse.github.io/bcd-modul-bo-mathematik-b/lernpfad/r-folien-alle/index.html)

Installation und Erstellen der Unterlagen: siehe [INSTALLATION.md](INSTALLATION.md).

## Grundsatz

Die Veranstaltung ist ein inverted classroom: Vieles wird in Videos erklärt, in Präsenz werden Fragen
besprochen und Aufgaben bearbeitet. Daraus ergibt sich die Trennung:

- **Material** (Skript, Folien, Aufgaben) ist nach Themen geordnet und liegt in den Bausteinen. Ob ein
  Foliensatz im Video oder in Präsenz verwendet wird, ist keine Eigenschaft der Folien.
- **Ablauf** (welche Woche was, Agenda) steht nur in Moodle: Die Wochen-Tabs enthalten Agenda und Links auf die
  Unterlagen.
- Was nur zu dieser Veranstaltung gehört (Einführung, Studienarbeit), liegt in `bausteine/veranstaltung` und
  bindet die allgemeinen Bausteine an die Vorlesung an.

## Aufbau

```
bausteine/                 Git-Submodule mit den eigentlichen Inhalten
  bcd-bausteine-statistik    Statistik: Skript, Aufgaben (Module m-*)
  bcd-bausteine-r            R: Folien, Aufgaben (Module w-*)
  veranstaltung              nur für diese Veranstaltung (Einführung, …), kein Submodul
lernpfad/                  Sammlungen (loi-moi) des Lernpfads, Namen nach dem Muster <quelle>-<art>
  statistik-skript           Skript Statistik (HTML + PDF)
  statistik-folien           Folien Statistik (PDF, Typst)
  r-folien                   R-Folien, einzeln und als Zip zum Herunterladen
  r-folien-alle              alle R-Folien in einem Dokument
  aufgaben                   Aufgabenblätter mit Lösungen (HTML + PDF)
  veranstaltung              Folien zur Veranstaltung (Einführung, …), einzeln und als Zip
__output/                   gerenderte Unterlagen, wird auf GitHub Pages veröffentlicht
_quarto.yml                Quarto-Projekt im Hauptordner, nur für make preview (bausteine/veranstaltung)
_brand/                    HSBO-Brand (hsbo-brand)
_extensions/               Quarto-Extension tinh
```

### Bausteine zusammensetzen

Die Inhalte werden nicht in den Sammlungen geschrieben, sondern in den Bausteinen. Jede Sammlung in `lernpfad/` setzt die Quarto-Extension [loi-moi](https://github.com/matthiasbaitsch/quarto-loi-moi) zusammen: Die `_collection.yml` nennt das Rezept und die Bausteine je Eintrag (`items`), der Pre-Render im `_quarto.yml` der Sammlung füllt `c/`, Quarto rendert anschließend den Inhalt von `c/`. Titel kommen aus dem `_about.yml` des Bausteins. Dafür reicht `quarto render lernpfad/<sammlung>`, z. B. `quarto render lernpfad/statistik-skript`. Die PDFs der R-Folien erzeugt `make render-decktape`.

```
bausteine/*  --loi-moi (Pre-Render) + _collection.yml-->  lernpfad/<sammlung>/c/  --quarto render-->  __output/<pfad>
```

`c/` wird bei jedem Rendern geleert und neu befüllt – dort nichts von Hand ändern. Inhaltliche Änderungen gehören in die Bausteine, die Auswahl und Reihenfolge in die `_collection.yml`.

| Sammlung                  | Quelle                                         | Ergebnis in `c/`                                   |
|---------------------------|------------------------------------------------|----------------------------------------------------|
| `lernpfad/statistik-skript` | `m-*/skript` aus `bcd-bausteine-statistik` | je Modul ein Ordner `NN-m-name/` mit einem Kapitel des Books |
| `lernpfad/statistik-folien` | `m-*/folien` aus `bcd-bausteine-statistik` | je Modul ein Ordner `NN-titel/` (aus dem Titel) mit Foliensatz, Bildern und Daten |
| `lernpfad/r-folien` | `w-*/folien` aus `bcd-bausteine-r`         | je Modul ein Ordner `NN-name/` mit Foliensatz und Projekt-Zip |
| `lernpfad/r-folien-alle` | `w-*/folien` aus `bcd-bausteine-r`    | je Modul ein Ordner `NN-name/` mit dem Foliensatz als Kapitel eines Dokuments |
| `lernpfad/aufgaben` | `m-*/aufgaben` und `w-*/aufgaben`          | je Blatt ein Ordner `NN-name/` mit Aufgabenblatt, Lösung und Zip |
| `lernpfad/veranstaltung` | `*/folien` aus `bausteine/veranstaltung` | je Foliensatz ein Ordner `NN-name/` mit Foliensatz und Projekt-Zip |
| `weitere-unterlagen` (keine Sammlung, nur `make render-weitere-unterlagen`) | `w-schreiben-mit-quarto`, `w-praesentationen-mit-quarto`, App aus `m-dichtekurven-und-normalverteilung/app` | drei Zips zum Herunterladen direkt in `__output/lernpfad/weitere-unterlagen/c/` |

### Quarto-Projekte

Im Hauptordner liegen `_brand/` und `_extensions/` sowie ein `_quarto.yml`, das nur noch für `make preview` (Dateien in `bausteine/veranstaltung`) gebraucht wird. Jede Sammlung in `lernpfad/` ist ein eigenes Quarto-Projekt mit `_quarto.yml` (`r-folien-alle` und `statistik-skript` als Book), die Symlinks auf Extension und Brand sind eingecheckt. Die Ausgabe landet unter demselben Pfad in `__output`, z. B. `__output/lernpfad/r-folien`.

### Aussehen

`lernpfad/veranstaltung` und `lernpfad/r-folien` verwenden die neutrale Quarto-Extension
[quarto-tinh](https://github.com/matthiasbaitsch/quarto-tinh) (Format `tinh-slides-revealjs`), die in beiden
Hauptordner unter `_extensions/` liegt. Aktualisieren mit `make update-extension`. Logo und Name der Hochschule
kommen aus der Brand [hsbo-brand](https://github.com/matthiasbaitsch/hsbo-brand) in `_brand/`, ebenfalls mit `make update-extension` aktualisiert. `statistik-skript` und `r-folien-alle` verwenden `tinh-notes`, `aufgaben` verwendet
`tinh-assignments` aus derselben Extension.

## Schnellstart

```bash
make update-from-github   # git pull + Submodule aktualisieren
make render               # Bausteine zusammensetzen und alle Projekte rendern
make clean                # __output und alle generierten Dateien entfernen
```

Bei jedem Push auf `main` rendert GitHub Actions die Unterlagen mit `make publish` (inklusive PDF der Folien) und veröffentlicht `__output`
auf GitHub Pages.
