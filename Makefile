# Aufgaben, R and statistics slides: one folder per item (loi-moi), those with PDFs in __output
SNAPSHOT_DIRS = $(sort $(patsubst __output/%/,%,$(dir $(wildcard __output/lernpfad/aufgaben/c/*/*.pdf \
                                                                  __output/lernpfad/r-folien/c/*/*.pdf \
                                                                  __output/lernpfad/statistik-folien/c/*/*.pdf)))) \
                lernpfad/statistik-skript

WEITERE_UNTERLAGEN = __output/lernpfad/weitere-unterlagen/c

publish: render

render: render-aufgaben render-r-folien render-r-folien-alle render-statistik-folien render-statistik-skript \
        render-veranstaltung render-studienarbeiten render-weitere-unterlagen write-teacher-link-pages

# Own project, loi-moi prepares c/ from bausteine/*/*/aufgaben as pre-render
render-aufgaben:
	quarto render lernpfad/aufgaben

# Own project, loi-moi prepares c/ from bausteine/bcd-bausteine-r/*/folien as pre-render and makes the PDFs with
# decktape as post-render
render-r-folien:
	quarto render lernpfad/r-folien

# Own project (book), loi-moi prepares c/ from bausteine/bcd-bausteine-r/*/folien as pre-render
render-r-folien-alle:
	quarto render lernpfad/r-folien-alle

# Own project, loi-moi prepares c/ from bausteine/bcd-bausteine-statistik/*/folien as pre-render
render-statistik-folien:
	quarto render lernpfad/statistik-folien

# Own project (book), loi-moi prepares c/ from bausteine/bcd-bausteine-statistik/*/skript as pre-render
render-statistik-skript:
	quarto render lernpfad/statistik-skript

# Own project, loi-moi prepares c/ from bausteine/veranstaltung/*/folien as pre-render
render-veranstaltung:
	quarto render lernpfad/veranstaltung

# One project per year, loi-moi puts the topics from studienarbeit/pool into studienarbeit/template.qmd as pre-render
render-studienarbeiten:
	quarto render lernpfad/studienarbeiten/2027

# Zips to download, each with one folder: the student projects Schreiben and Präsentationen mit Quarto from
# bcd-bausteine-r and the Mathematica app on density curves (linked from its notes and slides). Files listed one by
# one, since the CI of bcd-bausteine-r renders the building blocks in place
render-weitere-unterlagen:
	rm -rf $(WEITERE_UNTERLAGEN) && mkdir -p $(WEITERE_UNTERLAGEN)
	tmp=$$(mktemp -d) && \
	s=bausteine/bcd-bausteine-r/w-schreiben-mit-quarto && mkdir $$tmp/schreiben-mit-quarto && \
	cp -R $$s/schreiben-mit-quarto.qmd $$s/bibliographie.bib $$s/schreiben-mit-quarto.code-workspace $$s/bilder \
		$$tmp/schreiben-mit-quarto && \
	p=bausteine/bcd-bausteine-r/w-praesentationen-mit-quarto && mkdir $$tmp/praesentationen-mit-quarto && \
	cp -R $$p/praesentationen-mit-quarto.qmd $$p/praesentationen-mit-quarto.code-workspace $$p/bilder $$p/daten \
		$$tmp/praesentationen-mit-quarto && \
	mkdir $$tmp/kern-dichteschaetzer-app && \
	cp bausteine/bcd-bausteine-statistik/m-dichtekurven-und-normalverteilung/app/kern-dichteschaetzer-app.nb \
		$$tmp/kern-dichteschaetzer-app && \
	for d in schreiben-mit-quarto praesentationen-mit-quarto kern-dichteschaetzer-app; do \
		(cd $$tmp && zip -qr $(CURDIR)/$(WEITERE_UNTERLAGEN)/$$d.zip $$d -x '*/.*') || exit 1; \
	done; \
	rm -rf $$tmp

# Preview of one file in bausteine/ with the format of its folder, e.g.
# make preview FILE=bausteine/bcd-bausteine-r/w-ggplot2/folien/folien.qmd
# The submodules are Quarto projects of their own with tinh; R slides as revealjs, statistics slides as Typst.
# In VS Code the default build task (Cmd+Shift+B, .vscode/tasks.json) runs it for the open file
preview:
	@case "$(FILE)" in \
		*/bcd-bausteine-r/*/folien/*|*/veranstaltung/*/folien/*) format=tinh-slides-revealjs ;; \
		*/folien/*) format=tinh-slides-typst ;; \
		*/skript/*) format=tinh-notes-html ;; \
		*/aufgaben/*) format=tinh-assignments-html ;; \
		*) echo "FILE must be in a folder folien/, skript/ or aufgaben/: $(FILE)"; exit 1 ;; \
	esac; \
	quarto preview "$(FILE)" --to $$format

# Teacher link pages of loi-moi (links.html, links-site.html in lernpfad/), not published
write-teacher-link-pages:
	quarto run _extensions/matthiasbaitsch/loimoi/write-teacher-link-pages.ts lernpfad

snapshot:
	rm -rf __snapshot
	for d in $(SNAPSHOT_DIRS); do \
		p=$${d#lernpfad/}; p=$${p%%/*}; \
		mkdir -p __snapshot/$$p; \
		cp __output/$$d/*.pdf __snapshot/$$p/; \
	done

diff-snapshot:
	rm -rf __snapshot-diff
	for d in $(SNAPSHOT_DIRS); do \
		p=$${d#lernpfad/}; p=$${p%%/*}; \
		for f in __snapshot/$$p/*.pdf; do \
			n=`basename "$$f"`; \
			if [ ! -f "__output/$$d/$$n" ]; then \
				echo "removed:   $$p/$$n"; \
			elif diff-pdf -s "$$f" "__output/$$d/$$n"; then \
				echo "same:      $$p/$$n"; \
			else \
				mkdir -p __snapshot-diff/$$p; \
				diff-pdf -m --output-diff="__snapshot-diff/$$p/$$n" "$$f" "__output/$$d/$$n"; \
				echo "different: $$p/$$n"; \
			fi; \
		done; \
		for f in __output/$$d/*.pdf; do \
			n=`basename "$$f"`; \
			[ -f "__snapshot/$$p/$$n" ] || echo "new:       $$p/$$n"; \
		done; \
	done

quick-publish:
	$(MAKE) render-statistik-skript & s=$$!; \
	$(MAKE) render-r-folien render-statistik-folien render-aufgaben && wait $$s

quick-snapshot: quick-publish
	$(MAKE) snapshot

# Check the published pages from the link page of loi-moi (written by write-teacher-link-pages) and the links on
# them, with lychee (brew install lychee), also run on GitHub after deploying. At most 16 requests at a time and at least
# 200 ms between requests to the same host, otherwise GitHub Pages answers single requests with 503
check-links:
	grep -o 'https://bausteine-der-datenanalyse\.github\.io/[^"<]*\.html' lernpfad/links-site.html | sort -u \
		| xargs lychee --no-progress --max-concurrency 16 --host-request-interval 200ms --max-retries 5 --retry-wait-time 10

# Check the links in the Moodle course (URL activities and texts) through the web service, only locally: token in
# ~/.config/moodle/token (not in the repo), sent by POST. jq unescapes the JSON, links to Moodle itself are skipped
MOODLE = https://moodle.hs-bochum.de/webservice/rest/server.php
MOODLE_COURSE = 11679
MOODLE_CONTENTS = curl -s "$(MOODLE)?moodlewsrestformat=json&wsfunction=core_course_get_contents&courseid=$(MOODLE_COURSE)" \
	--data-urlencode "wstoken=$$(tr -d '[:space:]' < ~/.config/moodle/token)"

# Each broken and each redirected link (lychee lists redirects only with -v) with section, activity and the link to
# edit the activity, then the summary
MOODLE_REPORT = def where($$url): $$contents[0][] | .name as $$section | .modules[] \
	| select(any(.. | strings; contains($$url))) \
	| "  \($$section) → \(.name)\n  https://moodle.hs-bochum.de/course/modedit.php?update=\(.id)\n"; \
	(.error_map[][] | "\(.status.code // .status.text) \(.url)", where(.url)), \
	(.redirect_map[][] | "\(.redirects[0].code) \(.origin) → \(.redirects[-1].url)", where(.origin)), \
	"\(.errors) broken and \(.redirects) redirected of \(.unique) links", \
	(select(.errors == 0 and .redirects == 0) | ["🎉","✨","🌈","🚀","🍀","🌟","🥳","💯","🦄","🌻"] as $$e \
	| now as $$t | (($$t - ($$t | floor)) * 1000 | floor) as $$r \
	| [range(3) | $$e[($$r + . * 7) % ($$e | length)]] | join(" "))

check-moodle-links:
	@contents=$$(mktemp); result=$$(mktemp); \
	$(MOODLE_CONTENTS) > $$contents; \
	jq -r '.. | strings' $$contents | lychee --no-progress -v --format json --exclude 'moodle\.hs-bochum\.de' - > $$result; \
	status=$$?; \
	jq -r --slurpfile contents $$contents '$(MOODLE_REPORT)' $$result; \
	rm $$contents $$result; \
	exit $$status

bootstrap:
	R -e "install.packages(\"remotes\", repos = \"https://cran.uni-muenster.de\"); remotes::install_deps(upgrade = \"always\")"

# Update extensions tinh (also in the submodules statistik and r) and loi-moi (_extensions/) and brand of Hochschule
# Bochum (_brand/)
update-extension:
	for d in . bausteine/bcd-bausteine-statistik bausteine/bcd-bausteine-r; do \
		(cd $$d && quarto update matthiasbaitsch/quarto-tinh --no-prompt) || exit 1; \
	done
	quarto update matthiasbaitsch/quarto-loi-moi --no-prompt
	quarto use brand matthiasbaitsch/hsbo-brand --force

update-from-github:
	git pull
	git submodule update --recursive --remote

commit:
	git add .
	git commit -m "WIP"
	git push

update-commit: update-from-github commit

clean:
	rm -rf __output .quarto
	rm -rf lernpfad/aufgaben/c lernpfad/aufgaben/.quarto
	rm -rf lernpfad/r-folien/c lernpfad/r-folien/.quarto
	rm -rf lernpfad/r-folien-alle/c lernpfad/r-folien-alle/.quarto
	rm -rf lernpfad/statistik-folien/c lernpfad/statistik-folien/.quarto
	rm -rf lernpfad/statistik-skript/c lernpfad/statistik-skript/.quarto
	rm -rf lernpfad/veranstaltung/c lernpfad/veranstaltung/.quarto
	rm -rf lernpfad/studienarbeiten/*/c lernpfad/studienarbeiten/*/.quarto
