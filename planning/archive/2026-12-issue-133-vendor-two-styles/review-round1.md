## Checklist read

- code-check.md: the prose of all 14 H3 sections under "## Mechanisms" (table rows skipped; a few hundred characters were cut from the middle of two sections by output limits: "A guard's scope, escape hatches, and remedies" and "A wrapper's exit is not the work"), plus "Documentation Staleness". The other headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" not read (24).
- code-check-r.md: "A `data-raw/` script must load the source tree, not the installed package", "Regenerated binaries churn git even when nothing changed", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent", "`R CMD build` ships every top-level directory not in `.Rbuildignore`". The other 137 not read.
- code-check-spatial.md: "QGIS embeds a layer's style in the `.qgs`, so rewriting the `.qml` sidecar changes nothing", "An XML comment written into a `.qgs` must not contain `--`, which xml2 writes and every reader refuses", "A QGIS value map's empty choice is a fixed GUID value; its `<NULL>` label is editable". The other 100 not read.
- code-check-shell.md: no section read; the diff holds no shell.
- index, diff and changed files read from file (the index by its headings; the unchanged parts of CLAUDE.md and NEWS.md only by search)

## Findings

- **[severity: bug]** R/gq_style_qml.R:66 (and its generated copy, man/gq_style_qml.Rd:38) — the shipped help says "3 layers of 53 do". This branch makes that false. On `origin/main` the index holds 53 distinct vector layers, so the sentence was true there; at HEAD it holds 55 (58 vector rows: 55 shared, 3 overrides). The branch corrects the same count in CLAUDE.md:342 and in data-raw/styles_vendor.R:71 but not this copy, the only one a user of the package reads. Neither file is in the diff.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** inst/styles/vector/fire_perimeters_offline.qml with tests/testthat/test-gq_style_qml.R:232 — a plain test run fails on a machine that has the upstream template package installed. Measured on a copy of HEAD with installed upstream 0.128.0 and `RFP_STYLES_DIR` unset: `[ FAIL 1 | PASS 631 ]` for the style tests, "Drifted: vector/fire_perimeters_offline.qml (absent upstream)". With `RFP_STYLES_DIR` set to the checkout the full suite has no failures. The upstream commit that adds this style is on a feature branch only, not on its main. So the byte-identity guard stays red by default until upstream releases, and if the style changes before that merge, gq will have shipped a stale copy. The guard is working as written and issue #133 states the order (gq first), so no code is wrong; run the suite with the variable set, and re-run the vendoring script against the merged upstream commit before tagging.
  - **Rule:** none

- **[severity: fragile]** data-raw/styles_vendor.R:184-196 — already stale before this branch, but in a file it edits to remove a stale count, and contradicted by the run that produced this diff. The comment says upstream ships three raster styles no template uses ("Three today — airphoto_gray, dem_hillshade, dem_turbo"); the script prints five (also `dem_aspect8` and `dem_slope_class`). It says `rfp_raster_styles()` "serves four"; its lookup now has six rows. The pointer to line 522 of the upstream source for the quoted sentence now lands on unrelated code; the sentence is at line 592. tests/testthat/test-gq_style_qml.R (the comment above its last `expect_false()` in "the corpus holds only styles the templates actually use") repeats "the three" and says they are what the script reports skipping. Behaviour is unaffected: the positive pins in that test cover the two unnamed styles.
  - **Rule:** code-check.md "Documentation Staleness"

## Checked and found correct

- All 65 vendored QML files are byte-identical to the upstream checkout. Re-running data-raw/styles_vendor.R on a copy of HEAD reproduces every file under inst/styles/, index.csv included.
- CLAUDE.md:342 "55 shared vector styles", 3 overrides, 1 raster, 6 services: all match index.csv and the files on disk.
- data-raw/styles_vendor.R:71 "agree on every current layer name": the script's drift guard passes on all 58 rows.
- NEWS.md, `fire_perimeters_offline`: a categorized renderer on `fire_status`; `Out` is 127,127,127 at 0.26 mm, and the empty-value catch-all is 255,0,0 at 0.42 mm. Both are drawn with no fill. By reading, the match is on the exact string, so `Out of Control` falls to red, as do unknown and missing values. I did not render it.
- NEWS.md, `dem_steep_identify`: polygon style, fill style `no`, outline style `no`, `Identifiable` is 1.
- The added lines were searched for home paths, IP addresses, local host names, env files, credentials, URLs and account handles: none found.
