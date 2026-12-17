# Installation

## Voraussetzungen

Folgende Software muss installiert sein:

- [Git](https://git-scm.com/)
- [R](https://cran.r-project.org/)
- [Quarto](https://quarto.org/)
- **rsvg-convert** – wird von Quarto benötigt, um SVG-Bilder in PDF zu konvertieren.
- [decktape](https://github.com/astefanutti/decktape) – erzeugt die PDFs der R-Folien; mit [Node.js](https://nodejs.org/) installieren: `npm install -g decktape`


### rsvg-convert installieren

#### macOS (Homebrew)

```bash
brew install librsvg
```
#### Windows

Unter Windows wird rsvg-convert über [Chocolatey](https://chocolatey.org/) installiert,
einen Paketmanager für Windows.

**Schritt 1: Chocolatey installieren (einmalig)**

 PowerShell **als Administrator** öffnen:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
```

**Schritt 2: rsvg-convert installieren**

```powershell
choco install rsvg-convert
```

**Schritt 3: Prüfen**

Eine **neue** PowerShell öffnen und testen:

```powershell
rsvg-convert --version
```

Wenn eine Versionsnummer erscheint, hat alles geklappt.

## Repository auschecken

```bash
git clone --recurse-submodules https://github.com/bausteine-der-datenanalyse/bcd-modul-bo-mathematik-b.git
```

## R-Pakete installieren

Eine R-Shell im Projektverzeichnis starten und Folgendes eingeben:

```r
options(install.packages.compile.from.source = "never")
options(pkgType = "binary")
install.packages("remotes")
remotes::install_deps(upgrade = "always")
```

Alternativ `make bootstrap`.

## Unterlagen erstellen

1. Im Projektverzeichnis die neuesten Änderungen holen (oder `make update-from-github`):

```bash
git pull
git submodule update --remote
```

2. Rendern mit `make render` (alles) oder `make render-<sammlung>` (einzeln, z. B. `make render-statistik-skript`). Die Extension loi-moi setzt die Inhalte aus den Bausteinen beim Rendern selbst zusammen (füllt den Ordner `c/` der Sammlung), daher genügt auch `quarto render`. Die PDFs der R-Folien entstehen mit, wenn die ganze Sammlung gerendert wird (braucht decktape). Die Zips von `weitere-unterlagen` erzeugt `make render-weitere-unterlagen`. Ohne `make`:

```bash
quarto render lernpfad/statistik-skript
quarto render lernpfad/statistik-folien
quarto render lernpfad/aufgaben
quarto render lernpfad/veranstaltung
quarto render lernpfad/r-folien
quarto render lernpfad/r-folien-alle
```

Die Ausgabe landet unter demselben Pfad in `__output`, z. B. `__output/lernpfad/aufgaben`.
