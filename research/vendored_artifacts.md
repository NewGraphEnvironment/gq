# What gq copies from the template package, who owns it, and how staleness is caught

**Verified:** 2026-11-05 against the template repo's v0.93.0; "Known gaps" re-verified 2026-11-15 · **Issues:** gq#100 (gq#70, #78, #86, #92), gq#105 · **Produced by:** in-memory re-extraction with gq's own walkers from a detached worktree of the template repo at the tag; the corpus sweep in `tests/testthat/test-qml_consistency.R`; a column query against the newgraph database. The story is in `planning/archive/2026-11-issue-100-vendored-artifacts/`.

## The five copies, and who owns each

| gq file | built from (in the template package) | owner of the content |
|---|---|---|
| `inst/registry/template_groups.csv` | `inst/templates/*.qgs` | The template package. Since v0.77.0 the `.qgs` files are build output of the template package's roster CSVs (`data-raw/qgs/roster/`), still committed |
| `inst/registry/template_layers.csv` | the same `.qgs` walk | The template package, the same roster. An open placement-reconciler issue outside this repo names those roster files as the owner of structure |
| `inst/registry/themes.csv` | the `.qgs` visibility presets | The template package's theme registry. Projects compose their own themes in their own config (base plus additions and removals), which never reach the templates |
| `inst/registry/form_types.csv` | `inst/lookups/rfp_form_types.csv` | The template package. Its form-styling issue calls the re-vendor "the intended handshake" |
| `inst/styles/` (QML) | `inst/extdata/styles/` | intended to move to gq (an open issue in the template package's repo); the template package authors it until then |

`groups.csv` is gq's own file, and the template package reads it only for membership and `source_type` (`rfp_project_layers()`, `rfp_project_create()`); see `rfp_layer_sourcing.md`. Placement and order inside it are gq's claim, checked against `template_layers.csv`.

**Copy the composed answer, not the template package's lookups.** The template package's theme lookups have the right key shape but the wrong row counts, because several of them are *composed* into the shipped presets. The built `.qgs` holds the composed result. The same holds for groups and layers: copy the built template, not the roster CSVs.

## How staleness is caught

A guard that reads a committed copy cannot see the copy go stale: `template_groups.csv` sat two months behind with the suite green, and `themes.csv` before it.

- `R/utils_vendored.R` holds one builder per roster and one writer, `vendored_write()`, shared by the `data-raw/` generators and `tests/testthat/test-vendored_currency.R`. The test rebuilds each roster from a checkout of the template package and compares the file, line for line, with the committed one.
- The test runs only when `RFP_TEMPLATE_DIR` and `RFP_LOOKUPS_DIR` point at a checkout. An installed copy is routinely behind (measured several times, versions in the generators' comments), so falling back to it fails falsely.
- The template package is not installable from gq's CI, so gq's CI can never run the test. The check that runs on every change to the template package has to live in the template package's CI, which can clone gq with no credential (filed there).
- **Sort with `method = "radix"`.** `order()` collates by `LC_COLLATE`: the generators run under `Rscript` (`en_US`) and testthat forces `C`. "Low detail - roads" and "Low Detail - Salmon Model" swap between the two, as do `roads_dra` and `roads2`, so a bare sort makes the test fail with nothing stale, in a way re-running the generator cannot clear.

## What the QML corpus can and cannot be checked for without a database

Measured over all 60 files at v0.93.0:

- Tags that configure one field (`alias`, `default`, `constraint`, `constraintExpression`, `attributeEditorField`) name a field in the file's own `<fieldConfiguration>` in every file. They are held to it.
- `editable`, `labelOnTop`, `reuseLastValue` and the attribute table's `column type="field"` are a **snapshot of every column QGIS once saw**. 26 of the 53 vector files name fields there that their roster lacks, 497 names in all; `crossings_pscis_assessment` alone carries 70 uppercase columns from an older source. QGIS ignores them. The four dead `fish_obsrvtn_pnt_distinct_id` references in the bcfishobs style are in this class, so no rule over these tags can pick them out.
- An expression may name a real column that has no widget. The roster is a subset of the layer's columns, so "must be in the roster" refuses correct files (the bcfishobs `"species_name"` preview). Six bare references outside their roster are pinned as undecidable.
- Against the newgraph database: `bcfishobs.observations` has 34 columns. `linear_feature_id` and `species_name` resolve, and `fish_obsrvtn_pnt_distinct_id` does not. `fid` is the key OGR adds to the GeoPackage layer the style is applied to, so it is legitimate. The database's copies of BC Data Catalogue layers hold only a subset of the WFS columns the template package downloads, so they cannot settle a bcdata layer's field references.

## Known gaps

- Order between sibling subgroups, and a subgroup's position among its parent's layers, disagree with the templates: gq cannot express either without an order key shared by layers and subgroups (gq#104). Order *within* a group agrees since gq#105 (2026-11-15), held by `order_drift()` in `tests/testthat/test-template_drift.R`. The witness for the shared key is already vendored: `template_layers.csv`'s `order` and `template_groups.csv`'s depth-2 `order` are one sibling index over a parent's layers and subgroups together, so they have gaps where the other kind sits.
- `reg_qgis_restoration.json` is also extracted from the template package's `.qgs`, and `test-vendored_currency.R` compares it too (gq#102). At v0.93.0 it matched on 48 of 48 layers except bcfishobs `source_layer`.
