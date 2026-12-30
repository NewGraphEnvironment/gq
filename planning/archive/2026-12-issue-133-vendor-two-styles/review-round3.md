## Checklist read
- code-check.md: by heading. Read the prose of all 14 H3 under `## Mechanisms`, plus "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it". Not read: the other 23 H3 headings.
- code-check-r.md: by heading. Read "A `data-raw/` script must load the source tree, not the installed package", "Regenerated binaries churn git even when nothing changed", "Tests that silently do not run", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent", "`R CMD build` ships every top-level directory not in `.Rbuildignore`". The rest not read.
- code-check-spatial.md: by heading. Read "QGIS embeds a layer's style in the `.qgs`, so rewriting the `.qml` sidecar changes nothing", "A QGIS value map's empty choice is a fixed GUID value; its `<NULL>` label is editable", "An XML comment written into a `.qgs` must not contain `--`, which xml2 writes and every reader refuses". The rest not read.
- code-check-shell.md: no section read; the diff holds no shell.
- index, diff and changed files read from file (index by its headings; the diff without its XML body lines, which were checked by byte comparison and by parsing; CLAUDE.md above its marker around every style mention; NEWS.md: the new entry only)

## Enumeration

Population: every hit for the corpus, the store, QML or a style file in the tracked tree, read in context. Left out: released NEWS entries, `planning/archive/` (history), and the synced conventions in CLAUDE.md. 53 items: 11 false (marked F), 5 that repeat a false one or sit beside it (10, 16, 23, 39, 41), 2 not judged in part (2, 27), 35 that hold. The 16 false or related items make the 9 findings below. Measured against `inst/styles/` at HEAD, the upstream checkout's store and tests, and a re-run of the vendoring script in a copy.

Facts used: 65 rows and 65 files in gq: 1 raster, 6 service, 58 vector (55 shared, 3 overrides). Upstream store: 73 files (58 vector, 6 raster, 6 service, 2 form, 1 seed).

CLAUDE.md
1. :322 "The QML corpus is the same styles in QGIS's own form": holds as a statement of form. As membership it would not: 10 corpus keys are not in `reg_main.json`.
2. :321 "~20 properties ... up-to-73 and up-to-5 a `.qgs` carries": up-to-5 holds (5 symbol layers, sub-symbols included). 73 NOT JUDGED: it does not say what it counts (30 on one symbol layer, 90 distinct names over a template).
3. :327-328 "read the bytes QGIS wrote": **F** (finding 1).
4. :333 "a layer only a custom CSV defines, which has no shipped QML": **F** (finding 4).
5. :342 "55 shared vector styles": holds.
6. :343 "the 3 layers whose symbology genuinely differs; everything else is shared": holds.
7. :345 "1 raster, 6 WMS/xyz basemaps": **F** (finding 6).
8. :346 layer names carry commas and one begins with a space: holds (one name with commas, one with a leading space).

README.md, vignettes/gq-intro.Rmd, DESCRIPTION, CITATION.cff
9. README:55 "the style file QGIS wrote, with nothing lost in translation": **F**, same claim as 3 (finding 1).
10. vignette:308 "the QML style QGIS authored, with everything intact": same family as 3, softer wording; listed under finding 1, not counted as a separate false one.
11. DESCRIPTION and CITATION.cff "The QGIS style files ship alongside": holds.

NEWS.md, development entry
12. "two more QGIS styles": holds (2 rows, 2 files).
13. "every other fire is red", "draws nothing": hold (rendered in round 2; attributes read again here).

R/gq_style_qml.R and its .Rd
14. :6 one name with commas, one begins with a space: holds.
15. :55 "A QML carries everything QGIS authored": holds as a contrast with the registry.
16. :60 "Unlike every other gq export, this returns a file path": false, but about exports, not the corpus; noted in finding 1.
17. :61 "byte-for-byte what QGIS wrote": **F** (finding 1).
18. :66 "3 layers do": holds.
19. :73 "Layer key, as used by gq_groups() and the registry ... See gq_groups() for the roster": **F** (finding 2).
20. :94 "three layers differ between templates; the rest are shared": holds.
21. error text "not every key has a QML": holds (8 `groups.csv` keys have none).

R/gq_symbol.R, R/gq_qgis_style.R, R/gq_qgs_extract.R, R/gq_reg.R, R/utils_vendored.R
22. gq_symbol.R:31 and :62 (and gq_symbol_size.Rd:38) "every point QML ... `scale_method = "diameter"`": **F** (finding 3).
23. gq_qgis_style.R:9 "that file is what QGIS itself wrote": same claim as 3, listed under finding 1.
24. gq_qgs_extract.R:105 and :383, and 8 notes in `reg_main.json`, "the QML from gq_style_qml() carries it/them": **F** for 2 of the 8 (finding 5).
25. gq_reg.R:64 `habitat_lateral` "sets 30% on top of the renderer's 0.4 opacity": holds.
26. utils_vendored.R:15 the script copies files and the test compares bytes: holds.

data-raw/styles_vendor.R
27. :5 "~20 ... up-to-73 ... up to five": as 2. NOT JUDGED for 73.
28. :57, :111 and the message at :129 "the upstream guard walks index -> file only": **F** (finding 7).
29. :63 one layer name begins with a space: holds.
30. :71 the two key rules "agree on every current layer name": holds on all 58 vector rows; "nothing on the upstream's side checks gq's rule": holds.
31. :98 "the 3 layers that genuinely differ": holds.
32. :123 `orphans_known` empty since the donor was deleted: holds.
33. :141 raster and services have no index: holds.
34. :183 "ships raster styles the templates do not use. The message below names them": holds; it printed five.
35. :188 `rfp_raster_styles()` also serves `habitat_lateral`, gq's one raster: holds.
36. :189 "The skipped styles all happen to back that roster": holds, all five.
37. :194 "the only two files" opening with `<map-layer-style-manager>`, dated 2026-09-20 over 66 files: holds as dated, and still true over 73.
38. :197 "None of the skipped styles is gq's to ship": holds with the roster rule.
39. :201 pointer to a line in the upstream package: stale line number, noted in finding 7.
40. gap comment "4 of the 8 ... 2 of 8": holds (the script prints 8 = 2 form + 6).

tests
41. test-gq_style_qml.R:16 "The direction the upstream's own store guard does not walk": as 28 (finding 7).
42. :33 "agree ... on every layer name": holds on all 65 rows.
43. :45 title, raster and service styles only those the templates use: holds.
44. :48-60 names, "two names to three": history of #90, holds as told.
45. :66 "the upstream's exporter walks maplayer[@type='vector'] so a raster cannot enter vector/index.csv": **F** (finding 8).
46. :78 "Raster styles that upstream ships and no template uses ... prints the whole list it skips": holds.
47. :113 "passes on every file": holds. :168 "the 3 layers": holds. The 0.25.1 / 0.30.1 counts name their versions: hold as dated.
48. test-qml_consistency.R:10-22, dated 2026-11-05: field-scoped tags name a roster field in every file that has a roster (12 files have none, and none of those carries such a tag); 26 files, 497 names, 70 in `crossings_pscis_assessment`, 4 dead tags: all hold today as well. "the uppercase WHSE columns": 68 of the 70 are uppercase; holds in substance.
49. test-qml_consistency.R `undecidable_pinned`, six references: holds (test passes with the new files).
50. test-composition_integrity.R:246 title, wms layers are exactly the services: holds. :247 "Two hand-maintained columns, authored separately": **F** (finding 9).
51. test-template_drift.R:362,366 the two parameter tables' QML is vendored: holds.

research, planning/backlog.md
52. research/vendored_artifacts.md "all 60 files at v0.93.0", "26 of the 53 vector files", "five copies"; research/README.md "four rosters and the QML corpus": hold as dated or as counted.
53. planning/backlog.md "holds four QMLs gq lacks (three raster, one vector)": dated 2026-11-04, holds as dated.

## Findings

None of these is in the vendored files. No test fails on any of them. Findings 1 and 2 are made wider by this branch; 3 to 9 are false on `origin/main` too.

- **[severity: bug]** R/gq_style_qml.R:61 (and man/gq_style_qml.Rd:33) — the help says "The QML is shipped as-is, byte-for-byte what QGIS wrote". It is byte-for-byte what the upstream store holds, which is a different thing. Both styles this branch adds were composed by upstream build scripts from another store style, with colours, categories and field lists changed, so QGIS never wrote those bytes. The three land-cover styles were built the same way. The same claim is at README.md:55 ("the style file QGIS wrote"), CLAUDE.md:327-328 ("the bytes QGIS wrote"), R/gq_qgis_style.R:9 ("what QGIS itself wrote", and its .Rd) and, more loosely, vignettes/gq-intro.Rmd:308. In the same paragraph, :60 says "Unlike every other gq export, this returns a file path"; `gq_gpkg_style_write()` returns its GeoPackage path, invisibly.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: bug]** R/gq_style_qml.R:73-74 (and man/gq_style_qml.Rd:10) — `layer_key` is documented as a key "used by gq_groups() and the registry", with "See gq_groups() for the roster". Neither new key is in `gq_groups()` or in the registry, so a user following the help cannot find the two styles NEWS announces. Eight corpus keys are missing from `gq_groups()`: the two new ones, `landcover_change_from`, `landcover_change_to`, `tree_cover_change`, `tracking` and the two `parameters_habitat_*`. Six of them predate this branch. The error message gives the same direction. The full list of keys is `index.csv`.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** R/gq_symbol.R:31-32 and :62 (and man/gq_symbol_size.Rd:38) — "every point QML in inst/styles/ carries `scale_method = "diameter"`". The drawn markers of `vector/crossings_modelled.qml` (lines 173, 203) and `services/frep_rip2021_mar2022.qml` (line 173) carry `area`: 2 of the 12 point styles. The comment uses this as its evidence that a registry size is a diameter. I did not test whether `area` changes the drawn size of those two, so the conversion itself is not shown to be wrong.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** CLAUDE.md:333 — "For a layer only a custom CSV defines, which has no shipped QML". Four layers that only `reg_custom.csv` defines do have one: `habitat_lateral`, `landcover_change_from`, `landcover_change_to` and `tree_cover_change`.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** inst/registry/reg_main.json, the `note` of `form_pscis` and `form_fiss_site` (written by R/gq_qgs_extract.R:383, same wording at :105) — both say "the QML from gq_style_qml() carries them". `gq_style_qml("form_pscis")` and `gq_style_qml("form_fiss_site")` both stop with "No QML for layer_key". The remedy in the note fails for 2 of the 8 layers that carry it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** CLAUDE.md:345 — "6 WMS/xyz basemaps". Four are basemaps. `fire_perimeters_current` and `frep_rip2021_mar2022` are map-service layers, in the "Web Mapping Services" group of `groups.csv`.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** data-raw/styles_vendor.R:57, :111 and the stop message at :129, and tests/testthat/test-gq_style_qml.R:16 — all say the upstream store guard walks index to file only and cannot see an unindexed file. Since 2026-11-27 the upstream store test also walks file to index ("every style file in the store is reachable from an index or its slug") and plants an unindexed `osm.trail.qml` to prove it. The check here still works; its stated reason, and what its message tells the reader, are out of date. In the same script, :201 cites line 522 of an upstream file for a quotation now at line 592.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** tests/testthat/test-gq_style_qml.R:66-67 — "the upstream's exporter walks maplayer[@type='vector'] so a raster cannot enter vector/index.csv". The exporter is not the only source of rows. The upstream exporter's own header says it would drop the rows of the land-cover styles and of both styles added here, and that they must be put back after a run. The stated reason a misfiled raster is unreachable therefore does not hold. No raster is misfiled today: all 58 vector rows are vector styles.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** tests/testthat/test-composition_integrity.R:247 — "Two hand-maintained columns, authored separately". Only `source_type` in `groups.csv` is. `kind` in `index.csv` is written by `data-raw/styles_vendor.R` from the upstream roster. The assertion is sound and passes.
  - **Rule:** none

## Checked and found right
- All 65 vendored QMLs equal the upstream checkout byte for byte. Re-running `data-raw/styles_vendor.R` in a copy of HEAD reproduced every file under `inst/styles/`, `index.csv` included.
- In that copy, with `RFP_STYLES_DIR` set, `test-gq_style_qml.R`, `test-qml_consistency.R` and `test-composition_integrity.R` pass with no failure, error or skip. The full suite was not run. A fresh roxygen run gives the same `gq_style_qml.Rd`.
- The statements earlier rounds changed all hold now: items 18, 30, 34, 36, 43, 46, 47 and 48.
- Added lines searched for home paths, addresses, host names, ports, env files, credentials and account handles: none found.
