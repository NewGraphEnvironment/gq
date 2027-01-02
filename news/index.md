# Changelog

## gq 0.26.1

- A tap in QGIS or Mergin Maps shows words on eight styles of
  [`gq_style_qml()`](https://newgraphenvironment.github.io/gq/reference/gq_style_qml.md),
  re-vendored from the upstream style store: `conservancy`,
  `first_nation_reserve`, `range_tenure` (its override too),
  `roads_dra`, `tracking`, `utm_zones`, `fire_severity` and `wetland`.
  Five named a column their layer does not hold and three the record’s
  id, so a tap showed a number.
- The `conservancy` label reads `conservancy_area_name`, the column the
  layer holds, in `reg_main.json` and the restoration registry. It read
  `protected_lands_name`, which the layer does not hold, so a label
  drawn from the registry had nothing to show.
- The descriptions on the
  [`gq_form_types()`](https://newgraphenvironment.github.io/gq/reference/gq_form_types.md)
  help page are tightened.

## gq 0.26.0

- [`gq_style_qml()`](https://newgraphenvironment.github.io/gq/reference/gq_style_qml.md)
  returns two more QGIS styles
  ([\#133](https://github.com/NewGraphEnvironment/gq/issues/133)).
  `fire_perimeters_offline` is for the province’s current fire
  perimeters held as a local layer: a fire marked `Out` is a thin grey
  outline and every other fire is red, one with an unknown or missing
  status included. `dem_steep_identify` is a polygon style that draws
  nothing, laid over a terrain-class raster so a tap finds a feature to
  describe.

## gq 0.25.2

- The theme roster is re-vendored from the upstream field templates,
  whose presets no longer name the four xyz basemaps (`bing_aerial`,
  `esri_satellite`, `esri_world_topo`, `google_satellite`). On the phone
  a basemap listed off in a theme still drew, so a theme now lists a
  basemap only where it switches one on, and no template theme does.
  `themes.csv` goes from 268 to 232 rows. The basemaps are still layers
  of both templates, and the opaque-basemap guard now asserts that no
  preset names one.

## gq 0.25.1

- The restoration registry and the form roster are re-vendored from the
  upstream field templates. The template now carries
  `old_growth_management_areas` and `national_park`, whose
  `reg_custom.csv` styles still win in `reg_main.json`, so nothing a map
  draws changes. The three stream layers lose their `note` that an
  active data-defined colour overrode their classes, because the
  template no longer has one, and `form_types.csv` gives `form_fhap`,
  `form_fish_sample` and `form_monitoring` the symbol and colour they
  now ship with. The QML corpus is re-vendored with them:
  [`gq_style_qml()`](https://newgraphenvironment.github.io/gq/reference/gq_style_qml.md)
  returns the new park and stream styles, and gains
  `landcover_change_from`, `landcover_change_to` and
  `tree_cover_change`.

## gq 0.25.0

- **`gq_mapgl_basemap(basemap = "esri_satellite")` draws Esri World
  Imagery
  ([\#123](https://github.com/NewGraphEnvironment/gq/issues/123)),** the
  service the registry already names `esri_satellite` (“Esri Satellite”
  in the QGIS templates), so a web map can show the ground beneath its
  layers. It is keyless, with the service’s own credit after “Powered by
  Esri”, as `"esri_topo"` has. Its `maxzoom` is 18: over BC’s land the
  service has zoom 18 nearly everywhere, and where a zoom is missing it
  answers with a grey “Map data not yet available” tile. Zoom 18 is
  missing north of about 59.15 N east of about 134 W and over parts of
  the open sea, where a view at zoom 16.5 or more shows grey tiles.
- The README’s Ecosystem table is rendered from the shared registry of
  New Graph Environment’s packages.

## gq 0.24.0

- **The registry carries labels, casing, the railway’s ticks and layer
  opacity as QGIS draws them, and maps can take their labels from it
  ([\#103](https://github.com/NewGraphEnvironment/gq/issues/103)).**
  [`gq_qgs_extract()`](https://newgraphenvironment.github.io/gq/reference/gq_qgs_extract.md)
  reads each label’s column, or keeps a computed label as
  `label.expression`, with its weight, placement and halo
  ([\#6](https://github.com/NewGraphEnvironment/gq/issues/6)). It reads
  a casing beneath a line and the railway’s ticks as an `overlay`
  ([\#24](https://github.com/NewGraphEnvironment/gq/issues/24)), and
  folds `<layerOpacity>` into every opacity
  ([\#38](https://github.com/NewGraphEnvironment/gq/issues/38)). `.qlr`
  files are pinned by a test
  ([\#23](https://github.com/NewGraphEnvironment/gq/issues/23)).
  [`gq_tmap_labels()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_labels.md)
  and
  [`gq_mapgl_labels()`](https://newgraphenvironment.github.io/gq/reference/gq_mapgl_labels.md)
  turn a registry label into
  [`tm_text()`](https://r-tmap.github.io/tmap/reference/tm_text.html)
  and
  [`add_symbol_layer()`](https://walker-data.com/mapgl/reference/add_symbol_layer.html)
  arguments ([\#7](https://github.com/NewGraphEnvironment/gq/issues/7)),
  and both vignettes now take their labels from the registry. Registry
  label sizes are now points and halos millimetres, so the town label
  reads 9 rather than 12.
  [`gq_mapgl_labels()`](https://newgraphenvironment.github.io/gq/reference/gq_mapgl_labels.md)
  converts them back to the same pixels. Suggests now asks for tmap 4.3
  or later, for its halo.

## gq 0.23.0

- **Layers draw in the templates’ order within each group
  ([\#105](https://github.com/NewGraphEnvironment/gq/issues/105)).**
  `groups.csv`‘s `order` disagreed with both QGIS templates in seven
  groups, and none of gq’s orders had been measured, so the templates’
  order is adopted. The change you can see is `Base - misc`: Esri
  Satellite now heads the basemaps, with ESRI World Topo last. Layers
  only gq carries keep the neighbour above them, so `town` moves up to
  sit after `glaciers`. Membership and `source_type` are unchanged.
  Where a subgroup sits among its parent’s layers, and the order of
  sibling subgroups, still differ from the templates
  ([\#104](https://github.com/NewGraphEnvironment/gq/issues/104)).

## gq 0.22.0

- **A registry layer’s style can go to QGIS as a QML, and into a
  GeoPackage
  ([\#115](https://github.com/NewGraphEnvironment/gq/issues/115)).**
  [`gq_qgis_style()`](https://newgraphenvironment.github.io/gq/reference/gq_qgis_style.md)
  builds a QGIS QML from any line or polygon layer in a registry,
  including one only a
  [`gq_reg_custom()`](https://newgraphenvironment.github.io/gq/reference/gq_reg_custom.md)
  CSV defines: a categorized renderer with each class’s value, label,
  colour, width, dash and opacity, or a single symbol for an
  unclassified layer.
  [`gq_gpkg_style_write()`](https://newgraphenvironment.github.io/gq/reference/gq_gpkg_style_write.md)
  stores one or more QMLs in a GeoPackage’s `layer_styles` table through
  GDAL, one of them the default, so the layer opens in QGIS styled as
  the tmap and mapgl maps draw it. For layers gq ships a QML for,
  [`gq_style_qml()`](https://newgraphenvironment.github.io/gq/reference/gq_style_qml.md)
  is still the lossless choice.

## gq 0.21.0

- **The Bittner Creek data regenerates without a database
  ([\#110](https://github.com/NewGraphEnvironment/gq/issues/110)).**
  `data-raw/bittner_creek.R` reads the watershed polygon from
  `data-raw/bittner_wsd.gpkg` and fetches streams, lakes, railway and
  PSCIS from the BC Data Catalogue and roads from bcfishpass’s public
  copy of the Digital Road Atlas. Only `data-raw/bittner_wsd.R`, which
  moves the pour point, still needs fwapg. **Changed data:** the
  regenerated `bittner_*` datasets match the shipped ones row for row;
  `bittner_wsd`’s outline moves by up to 26 m (now simplified preserving
  topology), and `bittner_streams` drops Z values nothing read.

## gq 0.20.0

- **Web maps compose from the registry
  ([\#18](https://github.com/NewGraphEnvironment/gq/issues/18)).**
  [`gq_mapgl_basemap()`](https://newgraphenvironment.github.io/gq/reference/gq_mapgl_basemap.md),
  [`gq_mapgl_network()`](https://newgraphenvironment.github.io/gq/reference/gq_mapgl_network.md),
  [`gq_mapgl_layer()`](https://newgraphenvironment.github.io/gq/reference/gq_mapgl_layer.md),
  [`gq_mapgl_popup()`](https://newgraphenvironment.github.io/gq/reference/gq_mapgl_popup.md)
  and
  [`gq_mapgl_controls()`](https://newgraphenvironment.github.io/gq/reference/gq_mapgl_controls.md)
  build a MapLibre GL map in a few piped calls: a keyless basemap fitted
  to the data, water and streams styled from the registry with streams
  wider by stream order, one layer per call with its legend, popups
  assembled in the browser, and a layer switch. Each layer is checked
  against the data it draws, and its legend stacks with the others and
  hides with its layer. A new article, *Web maps with gq and mapgl*,
  draws the Neexdzii Kwa fish observations one switchable layer per
  species.
- **MapLibre gets the registry’s per-class opacity
  ([\#107](https://github.com/NewGraphEnvironment/gq/issues/107)).**
  `gq_mapgl_classes(layer, "fill-opacity")` and its line and circle
  siblings give one number when every class shares it and a match
  expression otherwise, reading a class with no opacity as opaque.
  **Visible change:** `bec_zone` now draws at 0.25 in a web map.

## gq 0.19.0

- **Breaking: the demo datasets `crossing`, `lake`, `road`, `stream` and
  `watershed` are removed
  ([\#51](https://github.com/NewGraphEnvironment/gq/issues/51)).**
  Nothing had used them since the first vignette moved to real Bittner
  Creek data. `R CMD check` now runs clean, and CI fails on a WARNING.
- **Breaking: `inst/registry/reg_qgis_fishpassage.json` and
  `inst/examples/reg_demo.json` are removed
  ([\#85](https://github.com/NewGraphEnvironment/gq/issues/85)).**
  Neither was read by anything.
- **Changed data: `bittner_wsd` is about 40 km², down from about 56 km²
  ([\#62](https://github.com/NewGraphEnvironment/gq/issues/62)).** It
  had been taken at the creek’s mouth, which lies inside the Fraser’s
  river polygon, so it took in the river corridor. It now comes from
  just above the mouth, and the other `bittner_*` datasets were
  re-pulled to match.
- **Basemap tiles carry their provider’s credit
  ([\#58](https://github.com/NewGraphEnvironment/gq/issues/58)).**
  [`gq_basemap_tiles()`](https://newgraphenvironment.github.io/gq/reference/gq_basemap_tiles.md)
  sets a `"credit"` attribute, and
  [`gq_basemap_blend()`](https://newgraphenvironment.github.io/gq/reference/gq_basemap_blend.md)
  carries the credits of both inputs. Both vignettes draw the credit
  below the frame.
- **The intro vignette is composed from the registry
  ([\#62](https://github.com/NewGraphEnvironment/gq/issues/62))**, with
  a registry legend, scale bar, keymap and tile credit, and the README
  describes what gq does today
  ([\#95](https://github.com/NewGraphEnvironment/gq/issues/95)).
- **`reg_main.json` has a currency test
  ([\#11](https://github.com/NewGraphEnvironment/gq/issues/11)).** A
  test fails when the shipped registry differs from a rebuild of its
  sources. `reg_qgis_restoration.json` is re-extracted from the template
  repo’s v0.93.0, and `xref_layers.csv` is documented as naming database
  tables ([\#84](https://github.com/NewGraphEnvironment/gq/issues/84)).
- References to private repositories in NEWS and test comments are
  described in words.

## gq 0.18.0

- **Classified layers draw at the opacity the registry gives them
  ([\#71](https://github.com/NewGraphEnvironment/gq/issues/71),
  [\#31](https://github.com/NewGraphEnvironment/gq/issues/31)).**
  [`gq_style()`](https://newgraphenvironment.github.io/gq/reference/gq_style.md)
  returns a per-class `opacities` vector, and
  [`gq_tmap_style()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_style.md)
  maps it to `fill_alpha` (polygons, points) or `col_alpha` (lines). A
  class the registry gives no opacity is drawn opaque, because the
  extractor records opacity only below 1.
  [`gq_tmap_legend()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_legend.md)
  swatches use the same values. **Visible change:** `bec_zone` now draws
  at 0.25 instead of opaque, and the translucent classes of
  `fire_severity`, `roads_dra` and `streams_all` now draw translucent,
  as they do in QGIS.
  [`gq_tmap_classes()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_classes.md)
  returns `opacities`. mapgl does not read per-class opacity yet
  ([\#107](https://github.com/NewGraphEnvironment/gq/issues/107)).
- **`labels` is named by class key**, as `values` already was, in
  [`gq_style()`](https://newgraphenvironment.github.io/gq/reference/gq_style.md)
  and
  [`gq_tmap_classes()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_classes.md),
  so `cls$labels[codes]` returns labels rather than `NA`
  ([\#55](https://github.com/NewGraphEnvironment/gq/issues/55)). A
  part-filled width or radius is drawn the same way on the map and in
  the legend.
- **[`gq_reg_custom()`](https://newgraphenvironment.github.io/gq/reference/gq_reg_custom.md)
  reads the CSV it documents
  ([\#42](https://github.com/NewGraphEnvironment/gq/issues/42),
  [\#75](https://github.com/NewGraphEnvironment/gq/issues/75)).** Only
  `layer_key` and `type` are required, and an absent column reads as
  empty. A classified line takes per-class `color`, `width`, `opacity`
  and `dash` from the stroke columns, so its width and dash reach the
  translators. A new `dash` column takes the QGIS line-style names
  (`dash`, `dot`, `dash dot`, …) or a dash pattern such as `"4;2"`, and
  any other value is an error that names the layer. A header column the
  reader will not read gets a warning that names it, so a misspelled
  `stroke_colour` no longer passes silently.
- **New registry styles for floodplain and habitat maps
  ([\#98](https://github.com/NewGraphEnvironment/gq/issues/98),
  [\#67](https://github.com/NewGraphEnvironment/gq/issues/67)):**
  `habitat_rule_comparison` and `habitat_expected_use` (lines),
  `floodplain_flood_factor`, `tree_cover_change`, and
  `landcover_change_from` / `landcover_change_to` in drift’s IO LULC
  palette. They are registry-only: no template carries them, so they
  have no `groups.csv` row.

## gq 0.17.0

- **The vendored rosters are current against the template repo’s
  v0.93.0, and a stale copy now fails a test
  ([\#100](https://github.com/NewGraphEnvironment/gq/issues/100)).**
  `template_groups.csv` had been two months behind: it gains
  `Floodplain` and `Restoration` in bcrestoration, and the two drift
  exemptions they needed are gone
  ([\#70](https://github.com/NewGraphEnvironment/gq/issues/70)).
  `form_types.csv` gains four forms (`form_general_monitoring`,
  `form_observation`, `form_scan`, `form_tree`), styles eDNA
  ([\#94](https://github.com/NewGraphEnvironment/gq/issues/94)), and
  **drops `form_trail_feature`**, which the template repo retired:
  [`gq_form_types()`](https://newgraphenvironment.github.io/gq/reference/gq_form_types.md)
  returns 16 spatial forms, up from 13.
- **Six layers move to the group the templates put them in
  ([\#68](https://github.com/NewGraphEnvironment/gq/issues/68)):**
  `streams_all` and `first_nation_reserve` to `Basemap/Waterbodies`,
  `fisheries_sensitive_watersheds` to `Basemap`, `stream_labels` to
  `Streams/Stream labels`, and the two terrain layers to
  `Basemap/Terrestrial Ecology`.
  [`gq_group_layers()`](https://newgraphenvironment.github.io/gq/reference/gq_group_layers.md)
  and
  [`gq_template_layers()`](https://newgraphenvironment.github.io/gq/reference/gq_template_layers.md)
  report the new placement. A new `inst/registry/template_layers.csv`
  records where each layer sits in each template, and the suite holds
  every `groups.csv` layer to it. The three non-spatial template tables
  stay unregistered by decision
  ([\#73](https://github.com/NewGraphEnvironment/gq/issues/73)).
- **Guards for the copies themselves.**
  `tests/testthat/test-vendored_currency.R` rebuilds the four rosters
  from a template-repo checkout and compares them line for line; it runs
  when `RFP_TEMPLATE_DIR` and `RFP_LOOKUPS_DIR` are set and skips
  otherwise
  ([\#78](https://github.com/NewGraphEnvironment/gq/issues/78)).
  `tests/testthat/test-qml_consistency.R` checks, over the whole QML
  corpus, that every field-scoped tag names a field the same file
  configures
  ([\#86](https://github.com/NewGraphEnvironment/gq/issues/86), which
  stays open: its four dangling tags sit in a tag class 26 files share).
  Rosters now sort by radix, so a build is the same under every locale.
- `DESCRIPTION` carries the package’s Zenodo concept DOI in
  `Config/DOI`, which `citation("gq")` and `CITATION.cff` read.

## gq 0.16.1

No change to the package’s functions. This release exists so the package
has a citable, archived version.

- **Citation.** The maintainer is the author, and New Graph Environment
  Ltd. the copyright holder and funder (`cph`, `fnd` in `Authors@R`) and
  the publisher in `CITATION.cff`. `citation("gq")` and
  [`knitr::write_bib()`](https://rdrr.io/pkg/knitr/man/write_bib.html)
  give the entry the stable key `gq`.
- `CITATION.cff` is regenerated from DESCRIPTION by the
  `update-citation-cff` workflow and is kept out of the build tarball.

## gq 0.16.0

- **The QML corpus is re-vendored: rfp had repaired two styles and gq
  had not pulled them
  ([\#90](https://github.com/NewGraphEnvironment/gq/issues/90)).**
  `vector/floodplains.qml` named `feature_name` as its
  `previewExpression` where rfp had corrected it to `floodplain_name` —
  so a floodplain identified itself by the wrong attribute in QGIS’s
  identify panel and layer tree.
  `vector/bcfishobs_fiss_fish_observations.qml` carried **5** fields the
  renamed `bcfishobs.observations` no longer has
  (`fish_obsrvtn_event_id`, `wscode_ltree`, `localcode_ltree`,
  `waterbody_key`, `species_id`), each across five blocks, and a
  `previewExpression` naming a column that no longer exists. Its
  configured roster goes **24 to 19**. Measured over the whole corpus,
  not just the two: **60 files checked, 2 drifted before, 0 after.**

  The direction is upstream-fixed and gq-stale, so this is a re-run of
  `data-raw/styles_vendor.R`, not an edit here. `inst/styles/index.csv`
  is byte-unchanged.

  This resolves **part** of
  [\#86](https://github.com/NewGraphEnvironment/gq/issues/86) — the
  preview expression, and 5 of the 7 fields it listed. Four
  `fish_obsrvtn_pnt_distinct_id` references remain. Whether the other
  two (`fid`, `linear_feature_id`) are dead **at all** is now an open
  question rather than a finding: an internal issue measured the
  surviving 19 against the live object and reports 0 dangling, which
  [\#86](https://github.com/NewGraphEnvironment/gq/issues/86)’s original
  list contradicts.
  [\#86](https://github.com/NewGraphEnvironment/gq/issues/86) has been
  re-scoped and retitled; its premise — that the byte-identity guard was
  green because upstream was identically wrong — expired when rfp moved.

- **The raster-exclusion guard is a positive set pin rather than a list
  of the styles to exclude.** `test-gq_style_qml.R` asserted
  `expect_false(any(c("dem_hillshade", "dem_turbo") %in% ...))`. A
  **negative literal set** goes blind exactly as upstream grows: rfp
  later added `airphoto_gray`, which no template uses either, and the
  guard had nothing to say about a name written after the list. It is
  now pinned by what the corpus **does** hold — `habitat_lateral`, and
  the six services — which cannot be outgrown, since a raster arriving
  upstream and being wrongly vendored fails whether or not anyone
  anticipated its name.

  Demonstrated rather than asserted: the new guard fails on an
  unanticipated raster, on `airphoto_gray` specifically, and on a
  wrongly dropped service, and the **old** guard passes on
  `airphoto_gray`.

  Nothing in the suite surfaced this — the vendoring script’s own stdout
  did, reporting three skipped rasters where its comment named two. That
  comment is corrected too, and so is its stated reason: the skip rule
  is absence from the template roster, **not** membership in
  `rfp_raster_styles()`. Those are different sets, and the fourth member
  of that roster is `habitat_lateral`, which gq does vendor.

- **The vendoring script’s gap report derives its form/gap split instead
  of restating it.** The comment said “the 4 forms are owned by
  `rfp_form_build()`”, written when `groups.csv` carried four form keys;
  it carries two today, so a reader of the message was told 4 of the 8
  reported gaps were out-of-scope forms when the truth was **2 forms and
  6 genuine**. The split is now counted at run time and cannot drift
  from the file it describes.

  That was the **third** stale population claim in this one script, and
  the enumeration that followed found two more of a different kind. A
  first sweep covered counts, member lists and superlatives and reported
  the class closed; review then found a **causal** claim and a
  **historical** one, both false, in the very paragraph that sweep had
  ticked. The comment had explained the `<map-layer-style-manager>`
  split as “QGIS-authored sidecars”, which rfp’s own reference nodes
  refute — all nine are QGIS-written and all nine open with `<flags>` —
  and asserted that `airphoto_gray` had been “repaired out of that
  form”, when it was `<flags>` at every revision including the one that
  created it.

  That paragraph then took two more attempts, each wrong in a different
  shape. The original had the **polarity** backwards. The first repair
  **threw out the variable** instead of flipping it — “authorship does
  not discriminate”, reasoned from nine reference nodes that are *all*
  QGIS-authored and *all* `<flags>`, a sample with no variation in the
  thing being tested. The second stated **authorship as the cause**,
  which `habitat_lateral` refutes from three lines up in the same
  comment: rfp lifted that one out of the templates itself and it opens
  with `<flags>`, so QGIS-authored implies `<flags>` while `<flags>`
  implies nothing.

  The cause is the export **boundary**, and rfp states it in one
  sentence (`R/rfp_qgs_style_set.R:522`): those two carry the tag first
  “because they were exported under the old `order =` override”. Their
  child lists are the `<maplayer>` tail from the point a positional scan
  stopped. Now stated and cited.

  The mechanism behind all five: every one of these claims is about rfp,
  and every sweep measured rfp’s **data** — never rfp’s **prose**. That
  settles counts, member lists and superlatives, and structurally cannot
  settle a causal or historical claim, because the output is what such a
  claim is *about*. Those are settled by reading the producer’s own
  account: roxygen at the site, the test that pins the behaviour, the
  README, then `git log --follow --name-status` for provenance.

- Both this and
  [\#88](https://github.com/NewGraphEnvironment/gq/issues/88) were
  invisible to CI for the same structural reason: the drift guard
  `skip_if_not`s without an rfp checkout, so it is green in CI and red
  only on a developer machine. That inversion is
  [\#78](https://github.com/NewGraphEnvironment/gq/issues/78) and is not
  addressed here.

## gq 0.15.0

- **The theme roster carries the three remaining xyz basemaps and
  `Trails`
  ([\#88](https://github.com/NewGraphEnvironment/gq/issues/88)).** An
  internal issue re-saved all nine visibility presets to hold every
  opaque basemap present-and-off, and `themes.csv` still recorded the
  pre-change membership, so gq and rfp disagreed about what nine themes
  contain. Re-extracted with `data-raw/reg_extract_themes.R` against rfp
  0.76.0: **232 to 268 rows**, 36 additions and 0 removals, the 9
  template-theme pairs unchanged. The added rows are `bing_aerial`,
  `esri_satellite`, `google_satellite` and `trails`, each at `false` in
  every preset of both templates.

  rfp carries the cross-repo drift guard for exactly this
  (`test-qgs_build_harness.R`), and it goes from **FAIL 9 to FAIL 0**.
  It `skip_if_not`s without a gq checkout, so it is green in CI and red
  only on a developer machine — the inverse of where a failure gets
  noticed, which is how the roster came to be stale in the first place.

- **The opaque-basemap guard now covers all four basemaps by data rather
  than one by coincidence.** `test-gq_groups.R` pinned that the roster
  named only `esri_world_topo`, with a comment recording that the pin
  existed to fail at this exact regeneration rather than let the shape
  counts be re-pinned as routine growth while a live satellite rode
  through on a green suite. It fired as designed. The set pin now names
  all four, and each is additionally asserted present in all 9 pairs: a
  key named by only *some* presets is unguarded in the rest, and the set
  pin alone cannot see that because the key is still present somewhere.

## gq 0.14.0

- **Three `aws` rows now say what the bucket actually stages
  ([\#82](https://github.com/NewGraphEnvironment/gq/issues/82)).** gq’s
  registry is what rfp *requests* — `rfp_project_create()` resolves its
  layer set through
  [`gq_template_layers()`](https://newgraphenvironment.github.io/gq/reference/gq_template_layers.md),
  not through rfp’s own `rfp_source_aws.txt`, which is only the
  gq-absent fallback. So a wrong `source_layer` here is a failed
  download on every project build, reported as one line in a long log
  and otherwise indistinguishable on a device from a layer that is empty
  in the AOI. Measured against the bucket, **7 of 9 distinct `aws`
  source_layers resolved; now 9 of 10**, and the one remaining 404 is
  deliberate and filed upstream.

  - `habitat_lateral` was typed `local` with the sentinel
    `source_layer == layer_key`, which is what stopped rfp ever asking
    for it — so every project clipped the raster by hand. It is now
    `aws` / `habitat_lateral.tif`, the one row whose `source_layer` is a
    **filename** rather than a `schema.table`: rfp fetches it with
    `rio mask` and writes a standalone `.tif` beside the project. This
    is not the project-raster `source_type`
    [\#72](https://github.com/NewGraphEnvironment/gq/issues/72) wants,
    and deliberately so — rfp computes its passes as
    `intersect(setdiff(rfp_manifest_types(), "frozen"), source_type)` —
    note the `setdiff`, since `frozen` is in that vector and still does
    not download, so vector membership alone is not the rule — and a
    term rfp does not know is silently dropped and the layer never
    downloads at all.
  - `bcfishobs_fiss_fish_observations` follows an upstream rename to
    `bcfishobs.observations`, read from the job that stages it rather
    than inferred from a bucket listing. `source_layer` is the S3 object
    stem, the GeoPackage table name *and* the `.qgs` `layername=` at
    once, so this fixes the download only — and **it must not ship ahead
    of an internal issue.** rfp drops a maplayer whose target is absent
    and not in the requested set. Before this change the old name was
    requested, so the 404 left the styled layer in place for a later
    refresh; with the rename in and rfp’s templates not, the old-named
    maplayer is **removed from the project**, symbology and all, while
    the data lands under a name nothing references. Projects built in
    that window need the layer re-added by hand.
  - `dam` is unchanged on purpose. `bcfishpass.dams` is staged by no job
    on any branch — a gap, not a retirement — and dropping the row would
    have hidden it (an internal issue).

- **The `aws`/`bcdata`/`fwa`/`osm` source rule no longer blesses any
  string with a dot in it.** It checked
  `grepl(".", source_layer, fixed = TRUE)` while its own comment claimed
  “a real, schema-qualified table”, and the two part company as soon as
  a source is a file. It is now an explicit `schema.table` shape plus a
  *named* file-target entry, so a layer added tomorrow must either look
  like a table or be a deliberate decision — never exempt by default.
  Worth knowing that shape cannot separate the two:
  `habitat_lateral.tif` matches a `^schema\.table$` regex as readily as
  a filename one, because `tif` is a valid table token.

- **The `bcfishobs` correction lives in `data-raw/reg_build_main.R`, not
  in the extracted registry**, following the pattern that script already
  uses for bcfishpass#13. The extracted JSON is a record of what rfp’s
  template says, so editing it would make the file lie about its
  provenance and be reverted by the next re-extraction; `reg_custom.csv`
  is not the route either, because
  [`gq_reg_merge()`](https://newgraphenvironment.github.io/gq/reference/gq_reg_merge.md)
  **replaces** a layer entry rather than merging its fields — a
  one-column row would have deleted the layer’s `mark` and `label` and
  it would have drawn as nothing. The block is self-retiring: it stops
  the build with “delete this block” once rfp’s templates carry the new
  name.

## gq 0.13.1

- **`.claude/`, `gq.Rproj` and a worktree’s `.git` no longer ship in the
  tarball.** `R CMD build` ships every top-level entry nothing excludes,
  so all three were landing in the library of anyone installing gq from
  GitHub, and `R CMD check --as-cran` reported the first two as NOTEs.
  Three `.Rbuildignore` lines; `Status: 2 WARNINGs, 2 NOTEs` becomes
  `Status: 2 WARNINGs`, and the tarball is otherwise unchanged at 226
  paths — none lost, none gained. The two remaining WARNINGs are
  separate and tracked in
  [\#51](https://github.com/NewGraphEnvironment/gq/issues/51).

- **`R CMD build` ships the `.git` file when you build from a git
  worktree, and that is worth knowing outside gq.** R excludes
  version-control entries with an `isdir`-gated rule, and a worktree’s
  `.git` is a *file* containing an absolute path to the developer’s
  machine — so nothing excluded it. `.gitignore`, `.gitattributes` and
  `.gitmodules` are safe, being covered by an ungated rule; `.git` is
  the only version-control name with a legitimate file form and no
  ungated rule, so it is the whole exposure. Any package built from a
  worktree has been shipping it.

  It stayed hidden because the guard that would have caught it tested
  `dir.exists(".git")`, which is false in a worktree — so in the
  checkout layout our conventions prescribe, the guard silently skipped.
  A guard that cannot run is not a weaker guard, it is an absent one.

- **`tests/testthat/test-build_hygiene.R` fails the suite when a
  top-level entry is neither shipped on purpose nor excluded on
  purpose.** The NOTE this replaces is non-blocking under the workflow’s
  deliberate `error-on: "error"`, so it had printed on every CI run
  since CI landed and gated nothing; a test failure is an ERROR in
  `checking tests`. The guard also asserts the other direction — that no
  `.Rbuildignore` pattern matches a path we ship, checked at every
  depth, since nothing in R reports a file that quietly stopped
  shipping.

  Also swept in: `.gitignore` excluded `.venv`, `__pycache__`, `dist`,
  `.vscode`, `.idea`, `*.egg-info` and `Thumbs.db` while `.Rbuildignore`
  excluded none of them, so any machine holding one shipped it.

## gq 0.13.0

- **`High Detail - Crossings` shows its layers in `bcrestoration_mobile`
  again.** The roster recorded that theme as enumerating 28 layers and
  showing none of them. That was a faithful extraction of a template rfp
  shipped as a stub, repaired upstream in an internal issue and released
  in rfp v0.47.0. 27 rows flip to visible; `esri_world_topo` stays off,
  as it is in `bcfishpass_mobile` too. Totals are unchanged at 232 rows
  over 9 template-theme pairs, and `reg_main.json` and `groups.csv` are
  untouched.

  It is the most used theme in the fleet, so it is worth being right.

- **The 0.3.0 note below is wrong, and is left standing as the record.**
  That entry justified keying themes by template with
  “`High Detail - Crossings` shows 27 layers in `bcfishpass_mobile` and
  0 in `bcrestoration_mobile`”. The zero was the stub, not a design.
  `template` is still rightly part of the key — `Land Tenure` ships in
  one template only, and the two templates are separate files free to
  drift — but the illustration was a defect mistaken for evidence.

  The general form is worth carrying: when a registry difference is the
  evidence for a schema decision, check that it is a decision.

- **The assertion that pinned the zero is replaced by two guards.** One
  reports drift between templates sharing a theme name; one reports any
  theme that shows nothing, over every template-theme pair rather than
  only the shared ones, because `Land Tenure` is restoration-only and a
  shared-scoped check cannot see an unshared theme at all. (Not because
  of the stub itself: `High Detail - Crossings` ships in both templates,
  so a shared-scoped check would have caught an internal issue. The
  widening is justified by the theme the stub happened to miss.)
  Alongside them the roster’s shape is now pinned (232 rows, 9 pairs, no
  duplicate key, `Land Tenure` at 26/22) and no theme may switch on any
  of the opaque xyz basemaps — with every wms layer *and every raster*
  pinned as opaque or overlay, and the subset the roster currently names
  pinned beside it, so neither a new basemap nor the pending an internal
  issue regeneration can be absorbed as roster growth. To escape the
  guard now a layer would have to be an opaque basemap that is neither a
  wms nor a raster, which is definitional rather than a coincidence in
  the current data. Each guard was run against a restored defect rather
  than assumed to work.

  What none of them assert is that the roster still equals what the
  templates say; that needs a live-template test and is tracked
  separately.

## gq 0.12.0

- **[`gq_form_types()`](https://newgraphenvironment.github.io/gq/reference/gq_form_types.md)
  — the roster of Mergin survey forms**, vendored from rfp into
  `inst/registry/form_types.csv`. gq declared four forms; rfp registers
  fourteen. The roster is a separate table from `groups.csv` because the
  two answer different questions: `rfp_qgs_form_add()` injects forms per
  project and a project’s config selects which, while `groups.csv`
  models per-template contents. Folding the roster in would have made
  [`gq_template_layers()`](https://newgraphenvironment.github.io/gq/reference/gq_template_layers.md)
  report thirteen forms for a template shipping two.

  `form_edna` and `form_monitoring` leave `groups.csv` and land here.
  They are real forms with collected field data; neither is in either
  shipped template.

- **`habitat_lateral` is registered, and it is the registry’s first
  raster.** It carries the full QGIS palette — band values 1 and 2, the
  QML’s colours and labels, and the renderer’s 0.4 opacity.
  [`gq_tmap_classes()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_classes.md)
  reads it; the translators do not render rasters, so
  [`gq_style_qml()`](https://newgraphenvironment.github.io/gq/reference/gq_style_qml.md)
  remains the answer for anything QGIS-facing.

- **Breaking:
  [`gq_tmap_style()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_style.md)
  and
  [`gq_mapgl_classes()`](https://newgraphenvironment.github.io/gq/reference/gq_mapgl_classes.md)
  now refuse a layer whose type they cannot render**, where both
  previously answered. The first returned an empty argument list, which
  `do.call(tm_polygons, list())` turns into tmap’s own defaults — a map
  that looks fine and is not the registry’s. The second returned a
  well-formed MapLibre match expression whose `["get", field]` reads a
  feature property, so on a raster source it resolved against nothing
  and painted every pixel the fallback colour.

  [`gq_mapgl_classes()`](https://newgraphenvironment.github.io/gq/reference/gq_mapgl_classes.md)
  also now requires a `type`, matching
  [`gq_mapgl_style()`](https://newgraphenvironment.github.io/gq/reference/gq_mapgl_style.md),
  which has always required one.

- [`gq_reg_custom()`](https://newgraphenvironment.github.io/gq/reference/gq_reg_custom.md)
  coerces `class_value` to character before using it as a class key. It
  was positional assignment for a numeric key, which the new raster
  convention — a paletted band keys on pixel value — invites.

## gq 0.11.0

- **Group names now match the shipped QGIS templates, and four of them
  changed.** `rfp_project_create()` copies a template and trims it, so a
  project’s tree node is literally the template’s string. gq spelling a
  group differently made the join fail in both directions, silently.

  | was                          | is                                |
  |------------------------------|-----------------------------------|
  | `Other Point Features`       | `Other point features`            |
  | `Roads/Rails/Pipelines`      | `Roads,Railways,Pipelines`        |
  | `Streams` / `Habitat Models` | `Streams` / `Habitat models`      |
  | `Basemap` / `BEC`            | `Basemap` / `Terrestrial Ecology` |

  **Grep your code for the four old strings.**
  [`gq_group_layers()`](https://newgraphenvironment.github.io/gq/reference/gq_group_layers.md)
  returns a zero-row data frame for an unknown group, with no error and
  no warning, so a hardcoded old name gets an empty result and no signal
  — the same silent-drop class this release exists to remove. `rfp` is
  the only known consumer and does not pass group names, so no shim is
  shipped.

- **`Base - Orthoimagery` is gone; it never existed in any template.**
  0.10.0 added its `templates.csv` row from `groups.csv` without
  checking a `.qgs`, at `group_order` 11 — *below* `Base - misc`, which
  holds all four opaque xyz basemaps. The registry was declaring
  `orthophoto_tiles` beneath ESRI World Topo, which is exactly the
  failure that has twice cost a field user a layer. `orthophoto_tiles`
  moves to `Basemap/Terrestrial Ecology`, where the template keeps it.

- **`Floodplain` and `Restoration` move above `Basemap`** in
  `bcrestoration_mobile`. `Basemap` holds the waterbody fills that draw
  over a land-cover change product — 46% of one project’s change area is
  water-class.

- **New guard: `inst/registry/template_groups.csv` and
  `tests/testthat/test-template_drift.R`.** The registry is now checked
  against the group tree of the shipped templates — composition both
  directions, byte- exact names, relative order on the intersection, and
  no group declared below the bottom of the template’s stack.
  Divergences are declared exemptions carrying a reason and an issue,
  each asserted still needed.
  [\#66](https://github.com/NewGraphEnvironment/gq/issues/66)

## gq 0.10.0

- **Template composition is now guarded, and two groups that were never
  mapped are.**
  [`gq_template_layers()`](https://newgraphenvironment.github.io/gq/reference/gq_template_layers.md)
  returns more layers for both shipped templates —
  `bcrestoration_mobile` 57 → 64, `bcfishpass_mobile` 58 → 61. A project
  built from a template was displaying cartography for data it never
  downloaded, because the chain
  `templates.csv → groups.csv → reg_main.json` is three joins deep and
  none of them reported a miss. `Base - Orthoimagery` had been mapped to
  zero templates for the entire history of the file with a green suite.
  [\#40](https://github.com/NewGraphEnvironment/gq/issues/40)

- **`source_type` now drives a real check, and two layers had the wrong
  value.** `harvest_area` and `planting_site` change from `bcdata` to
  `local` — a value change in a column
  [`gq_groups()`](https://newgraphenvironment.github.io/gq/reference/gq_groups.md)
  returns, not just extra rows. They are project-authored layers
  (“buffered river corridor”, “proposed restoration planting location”),
  never BCGW tables, so they now carry the `source_layer == layer_key`
  sentinel that `form_pscis` and `form_fiss_site` already used.

- **Two new registry layers.** `old_growth_management_areas` — the
  most-used layer in a 16-project corpus that the registry did not carry
  — with symbology **extracted** from a project that styles it.
  `national_park` with symbology **authored**, labelled as such in its
  `note`, reusing `provincial_park`’s colours rather than an invented
  hue. Neither has a renderer in the shipped `.qgs` templates, which is
  why neither was ever extracted.

- `group_order` is documented as a sort key only: per-template,
  requiring neither contiguity, a 1-based start, nor cross-template
  agreement. The two shipped templates happen to have those properties
  and do not define them.

## gq 0.9.0

- **Breaking for label text: the `ACCESS` `mapping_code` classes are
  relabelled.** `mapping_code` is
  `<habitat use>;<barrier status>[;INTERMITTENT]`, but the source QGIS
  project labelled token 1 `ACCESS` with the token 2 vocabulary, so
  every ACCESS class read back as a self-contradiction:

  | class | was | now |
  |----|----|----|
  | `ACCESS;NONE` | `No known barriers; no known barriers` | `Accessible; no known barriers` |
  | `ACCESS;MODELLED` | `No known barriers; potential barrier` | `Accessible; potential barrier` |
  | `ACCESS;ASSESSED` | `No known barriers; known barrier` | `Accessible; known barrier` |
  | `ACCESS;DAM` | `No known barriers; dam` | `Accessible; dam` |
  | `ACCESS;REMEDIATED` | `No known barriers; remediated` | `Accessible; remediated` |

  …and the five `;INTERMITTENT` variants of each, on `streams_salmon`,
  `streams_st` and `streams_bt` — 30 classes in all. Colours, widths,
  dashes and class keys are untouched.

  **If your project hand-decodes these tokens, you can delete that
  code.** At least three did. Anything that string-matches the old label
  text needs updating.

  This corrects an upstream authoring bug
  (NewGraphEnvironment/bcfishpass#13) at gq’s registry build.
  [`gq_reg_main()`](https://newgraphenvironment.github.io/gq/reference/gq_reg_main.md)
  is the corrected surface. Deliberately *not* corrected, because both
  must stay faithful to their source:
  [`gq_qgs_extract()`](https://newgraphenvironment.github.io/gq/reference/gq_qgs_extract.md),
  which copies the category label verbatim from whatever `.qgs` you hand
  it, and the shipped QML corpus
  ([`gq_style_qml()`](https://newgraphenvironment.github.io/gq/reference/gq_style_qml.md)),
  which is byte-identical to rfp’s store — so a style loaded into QGIS
  Desktop or QWC2 still shows the upstream wording until
  [\#13](https://github.com/NewGraphEnvironment/gq/issues/13) lands. The
  `reg_qgis_*.json` extraction artifacts are likewise left as-extracted.
  Closes [\#33](https://github.com/NewGraphEnvironment/gq/issues/33),
  [\#37](https://github.com/NewGraphEnvironment/gq/issues/37).

- **The composition vignette’s map now describes itself.** Its most
  prominent feature — a 397-feature salmon habitat network — was styled
  from the registry and missing from the legend entirely, while the
  prose beneath described its widths and dashes. Fixed, along with the
  reason it went unnoticed: a new test parses the map chunk and fails
  the build if any layer drawn from the registry is absent from the
  legend.

  The map also gained AOI containment, type sized for the width it is
  published at, and an editorial cut — 130 of 146 crossings are modelled
  candidates rather than surveyed sites, and at their correct size they
  buried the network the map exists to show.
  [\#61](https://github.com/NewGraphEnvironment/gq/issues/61).

- Both vignettes moved to
  [`bookdown::html_vignette2`](https://pkgs.rstudio.com/bookdown/reference/html_document2.html)
  with numbered figure captions; `bookdown` added to `Suggests`.

- Removed the dead `registry/` directory at the repo root — a
  build-ignored fossil superseded by `inst/registry/` at the original
  scaffold.

## gq 0.8.0

- **Point symbols now render at the size the registry says.** The
  mm-to-renderer conversion was a guessed constant in both backends —
  tmap divided by 3, mapgl divided by nothing — so the two disagreed by
  3x and neither matched QGIS. Measured on the drawn ink, tmap was
  putting every marker on the page **27% oversized**.

  New
  [`gq_symbol_size()`](https://newgraphenvironment.github.io/gq/reference/gq_symbol_size.md)
  does the actual unit conversion, and it depends on the **shape**. tmap
  sizes symbols in grid “lines” (5.08 mm), but R’s graphics engine then
  applies a per-`pch` factor, and base R normalises those by *area*
  where QGIS normalises by *extent*. A circle draws 3.81 mm of ink per
  size unit, a square 3.38, a triangle 5.13 — so one divisor cannot
  serve them all. MapLibre’s `circle-radius` is a true radius in CSS
  pixels, so `mm / 2 * 96/25.4`.

  **Every point layer changes size.** On gq’s own vignettes the
  crossings shrank 41% and stopped burying the stream network, while the
  falls doubled and the fish observations quadrupled to their true
  relative weight. A `scale` argument shrinks a whole map uniformly if
  you need that — one number, rather than the per-layer hand-tuning this
  replaces.

  Note the registry’s `radius` field is a **diameter**:
  [`gq_qgs_extract()`](https://newgraphenvironment.github.io/gq/reference/gq_qgs_extract.md)
  reads the QGIS `SimpleMarker` option named `size`, the marker’s
  overall extent, and stores it under a misleading name.

- **New:
  [`gq_symbol_shape()`](https://newgraphenvironment.github.io/gq/reference/gq_symbol_shape.md).**
  The registry has carried a mark shape for 15 layers since extraction —
  circle, square, star, triangle — and nothing translated it, so maps
  hardcoded their own marker codes. `star` becomes `pch = 8`, which
  draws a star and takes no fill; a filled circle would have silently
  discarded the distinction. mapgl returns `NULL`, since a MapLibre
  `circle` layer has no shape concept.

## gq 0.7.0

- **The default basemap provider changed, because the old one started
  serving a watermark.** Carto made their basemaps key-only; without a
  key they return an “API KEY REQUIRED” image. That image is a
  structurally valid PNG, so nothing errored, and a watermarked map
  reached the published documentation site.
  [`gq_basemap_tiles()`](https://newgraphenvironment.github.io/gq/reference/gq_basemap_tiles.md)
  now defaults to `Esri.WorldGrayCanvas` — keyless, and verified clean
  over BC extents.

  If you passed `provider` explicitly you are unaffected. If you relied
  on the default, your basemap changes appearance: the gray canvas is
  flatter than Positron, so a hillshade blend carries more of the
  terrain. In gq’s own vignettes the result is more legible, not less.

- **New: a flat-tile warning.** A provider can answer HTTP 200 with an
  image that is not a map.
  [`gq_basemap_tiles()`](https://newgraphenvironment.github.io/gq/reference/gq_basemap_tiles.md)
  now warns when a tile comes back as a single flat colour —
  `Esri.WorldTerrain` does exactly this over parts of BC. The tile is
  still returned, since a genuinely uniform extent (open ocean) looks
  identical and dropping it would destroy valid data.

  Watermarked tiles are deliberately *not* detected. Measured across
  zoom levels, a clean tile and a watermarked one have indistinguishable
  dark-pixel fractions, so any threshold would pass watermarks while
  looking like a check.
  [`?gq_basemap_tiles`](https://newgraphenvironment.github.io/gq/reference/gq_basemap_tiles.md)
  carries the numbers and the reasoning.

- **Fixed: the documented “a failed tile fetch costs the basemap, not
  the figure” pattern never worked.** Both vignettes held a `NULL`
  raster and passed it to
  [`tm_shape()`](https://r-tmap.github.io/tmap/reference/tm_shape.html),
  which rejects `NULL` outright — so the guard moved the failure into
  map composition instead of preventing it. If you copied that block,
  build the whole *layer* conditionally rather than the data:

  ``` r

  basemap <- if (is.null(canvas) || is.null(relief)) NULL else
    tm_shape(gq_basemap_blend(canvas, relief)) + tm_rgb()
  m <- basemap + tm_shape(aoi) + ...
  ```

  `NULL + tm_shape(...)` composes correctly, so an absent layer is the
  shape that holds.

## gq 0.6.0

- **Classified layers now render every aesthetic the registry defines,
  not just colour.** Line width, line dash and point size were collapsed
  to the *first registry class* and emitted as a scalar. For the
  `mapping_code` habitat layers that meant half the layer silently
  disappeared: habitat use drives width and barrier status drives
  colour, so every reach — spawning, rearing and access — drew at
  spawning width while the colours rendered correctly.

  Each axis now maps through its own scale, keyed on the same ordered
  class vector as colour.
  [`do.call()`](https://rdrr.io/r/base/do.call.html) callers need no
  change.

  Dash had a second symptom worth naming:
  [`gq_tmap_legend()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_legend.md)
  has emitted per-class `lty` since 0.3.0 while the map never read it,
  so the legend drew a dashed key beside a line the map drew solid — 15
  of 30 stream classes.

- The returned list changes shape for classified layers: `lwd` and
  `size` are now the classification field name rather than a number,
  alongside new `lwd.scale` / `lty.scale` / `size.scale` entries.
  Numeric axes fall back to the old scalar when the registry defines the
  value for only some classes.

- Unknown class values no longer abort the render. Fixed as a side
  effect of 0.5.1 passing `levels` — a layer whose data carries a code
  absent from the registry used to error with
  `All levels should occur in the vector names of values`.

## gq 0.5.1

- **Classified layers no longer mislabel when the data carries a subset
  of the registry’s classes.**
  [`tm_scale_categorical()`](https://r-tmap.github.io/tmap/reference/tm_scale_categorical.html)
  matches colours by name but labels by position, and derives its levels
  from the data — so with 3 of 26 road classes present, tmap took the
  first three labels whichever classes those were. The package’s own
  vignette was an instance: its arterial, highway and local roads drew
  as “Freeway” and “Highway”.

  [`gq_tmap_style()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_style.md)
  now passes `levels` alongside `labels`, from the same ordered registry
  vector, so the two cannot drift whatever the data holds. No signature
  changed — there is nothing for callers to pass or remember.

  Scope was narrower than it first appeared: classified layers set
  `tm_legend(show = FALSE)`, and colours already matched by name, so the
  drawn map was never wrong. What changes is the warning on every
  classified draw, and the legend for anyone who turns it back on.

## gq 0.5.0

- **Map composition, not just style translation.** Six helpers encode
  the cartography conventions as defaults:
  [`gq_bbox_aspect()`](https://newgraphenvironment.github.io/gq/reference/gq_bbox_aspect.md),
  [`gq_bbox_clip()`](https://newgraphenvironment.github.io/gq/reference/gq_bbox_clip.md),
  [`gq_scale_breaks()`](https://newgraphenvironment.github.io/gq/reference/gq_scale_breaks.md),
  [`gq_basemap_tiles()`](https://newgraphenvironment.github.io/gq/reference/gq_basemap_tiles.md)
  /
  [`gq_basemap_blend()`](https://newgraphenvironment.github.io/gq/reference/gq_basemap_blend.md),
  [`gq_tmap_legend()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_legend.md)
  and
  [`gq_tmap_keymap()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_keymap.md).

  Each replaces three to five copies scattered across the reporting
  repos, the package’s own vignette and the cartography skill. Two of
  those copies documented themselves as ports of this vignette, so the
  code had already made the round trip out of gq and back.

- Extracting them settled three disagreements the copies did not know
  they had.
  [`gq_bbox_aspect()`](https://newgraphenvironment.github.io/gq/reference/gq_bbox_aspect.md)
  applies the latitude correction from the CRS rather than hardcoding
  one answer — a projected copy and a geographic copy each had it wrong
  for the other’s input.
  [`gq_basemap_blend()`](https://newgraphenvironment.github.io/gq/reference/gq_basemap_blend.md)
  ships two named operators, because the gamma form suited to a relief
  tile service and the capped linear form suited to a DEM hillshade were
  believed to be the same thing.
  [`gq_bbox_clip()`](https://newgraphenvironment.github.io/gq/reference/gq_bbox_clip.md)
  keeps selecting features distinct from cutting them, which two
  near-identically named copies had blurred.

- [`gq_tmap_legend()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_legend.md)
  merges simple and classified layers into one legend per geometry type
  and can cut classified entries to the values present in the data.
  Layout is delegated to tmap 4.4’s `z` / `group_id` /
  [`tm_components()`](https://r-tmap.github.io/tmap/reference/tm_components.html)
  rather than reimplemented.

- [`gq_tmap_legend()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_legend.md)
  collapses rows that render identically, so `roads_dra`’s 26 classes
  become the 8 distinct appearances they actually draw as. A layer named
  twice therefore yields one entry unless the labels differ — the label
  is part of the key.

- Verified against the fish passage reporting originals on real cached
  rasters: identical bbox padding and scale breaks, and a bit-identical
  blend across 14.7 million cells.

## gq 0.4.0

- **The QGIS-native styles now ship alongside the registry.**
  `inst/styles/` carries 60 QML files — 50 shared vector styles, 3
  per-template overrides, 1 raster, 6 services — and
  `gq_style_qml(layer_key, template)` resolves a key to one.

  The registry models roughly 20 symbol properties and a single symbol
  layer, because that is what tmap and mapgl can render; a QML carries
  everything QGIS authored, including multi-layer symbols, casing and
  overlay, and per-class dash. Use the registry for tmap and mapgl, and
  the corpus for anything that speaks to QGIS — Desktop, Mergin field
  projects, QGIS Server / QWC2, or a `layer_styles` table.

  Passing a template is always safe: an override wins where one exists,
  the shared style otherwise, which covers the 50 of 53 layers that do
  not diverge.

  Unlike every other export this returns a **file path**, so callers get
  the bytes QGIS wrote without gq re-serializing them.

- gq does not lift QML from a `.qgs`. `data-raw/styles_vendor.R` vendors
  the artifact rfp already extracts and commits, a dev-only dependency
  matching the registry extract scripts. See
  [`?gq_style_qml`](https://newgraphenvironment.github.io/gq/reference/gq_style_qml.md)
  and the corpus section of `CLAUDE.md`.

## gq 0.3.0

- **Themes describe what the templates actually ship.** `themes.csv`
  named three themes — *Field View*, *Analysis View*, *UAV View* — that
  exist in no template, at a granularity QGIS does not use. It is now
  extracted from the templates by `data-raw/reg_extract_themes.R` as
  `template,theme,layer_key,visible`: 232 rows over the 9 themes the two
  templates carry.

  `template` is part of the key rather than a filter, because the same
  theme name carries different content in different templates —
  `High Detail - Crossings` shows 27 layers in `bcfishpass_mobile` and 0
  in `bcrestoration_mobile`.

- **Breaking:** `gq_theme_groups()` is replaced by
  `gq_theme_layers(theme, template = NULL)`. Group-granular rows could
  not express a theme that discriminates within a group, which is what
  QGIS themes do.
  [`gq_themes()`](https://newgraphenvironment.github.io/gq/reference/gq_themes.md)
  gains a `template` argument and returns the four-column frame.

- `habitat_lateral` joins `groups.csv`. It is a raster, so the
  vector-only
  [`gq_qgs_extract()`](https://newgraphenvironment.github.io/gq/reference/gq_qgs_extract.md)
  never saw it, yet every theme in both templates references it.

- [`gq_qgs_extract()`](https://newgraphenvironment.github.io/gq/reference/gq_qgs_extract.md)
  now uses the same `normalize_layer_name()` helper as name-based lookup
  instead of its own copy of the rule.

## gq 0.2.1

- The four xyz basemaps (`esri_world_topo`, `bing_aerial`,
  `esri_satellite`, `google_satellite`) join the roster in
  `Base - misc`. They were modelled nowhere before — baked into the
  upstream templates only — while the two data services in
  `Web Mapping Services` were already here. Measured against the
  templates rather than assumed: the six remote layers do **not** share
  a group.

## gq 0.2.0

- **Trail symbology.** The registry carried no trail, path, footway,
  cycleway or bridleway layer, so a project that added a trail network
  had nothing to style it with. `trails` is now a classified line layer
  on `highway` — the only tag populated on every feature, where
  `bicycle` sits on 16.4% and would put most features in a fallback
  class. Classes differ by colour, dash *and* width, so the map reads in
  printed greyscale as well as in colour.
- The style is **authored in a QGIS project and extracted**, not
  hand-written as registry rows. A classified line authored through
  `reg_custom.csv` comes back with per-class `width` and `dash` both
  `NULL`, because that path emits `outline_width`/`outline_color` while
  the translators read `width`/`dash` — and dash is exactly what
  distinguishes a trail from a road.
- `data-raw/reg_extract_restoration.R` accepts `RFP_TEMPLATE`, pointing
  at a source checkout. Without it
  [`system.file()`](https://rdrr.io/r/base/system.file.html) resolves to
  the installed package, which is routinely behind: when this style was
  extracted the installed copy was three releases old and its template
  carried no trail layer, so the run would have silently produced a
  registry missing the layer it was made for.

## gq 0.1.0

First release.

- Capture the QGIS dash pattern on classified line layers
  ([\#32](https://github.com/NewGraphEnvironment/gq/issues/32)). The
  extractor previously dropped per-class line style, so dashed classes
  (e.g. the `;INTERMITTENT` stream classes in `streams_salmon`) came out
  solid.
  [`gq_style()`](https://newgraphenvironment.github.io/gq/reference/gq_style.md)
  now surfaces a per-class `dashes` vector,
  [`gq_tmap_classes()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_classes.md)
  returns it, and
  [`gq_mapgl_style()`](https://newgraphenvironment.github.io/gq/reference/gq_mapgl_style.md)
  consumes the exact pattern. The raw QGIS value is stored so each
  backend renders it as it can (mapgl uses the exact `line-dasharray`;
  tmap maps to `lty`).

- Add groups, templates, and themes composition layer
  ([\#28](https://github.com/NewGraphEnvironment/gq/issues/28)). Three
  CSVs in `inst/registry/` model how layers compose into QGIS projects —
  group membership with nesting and z-order, project templates, and
  visibility themes. Seven new functions:
  [`gq_groups()`](https://newgraphenvironment.github.io/gq/reference/gq_groups.md),
  [`gq_group_layers()`](https://newgraphenvironment.github.io/gq/reference/gq_group_layers.md),
  [`gq_templates()`](https://newgraphenvironment.github.io/gq/reference/gq_templates.md),
  [`gq_template_groups()`](https://newgraphenvironment.github.io/gq/reference/gq_template_groups.md),
  [`gq_template_layers()`](https://newgraphenvironment.github.io/gq/reference/gq_template_layers.md),
  [`gq_themes()`](https://newgraphenvironment.github.io/gq/reference/gq_themes.md),
  `gq_theme_groups()`. All 53 registry layer keys mapped to 12 canonical
  groups.

- Add
  [`gq_style()`](https://newgraphenvironment.github.io/gq/reference/gq_style.md)
  — backend-agnostic style resolver with name-based registry lookup.
  Accepts layer names like `"lake"` or `"Crossings - PSCIS assessment"`,
  normalizes to registry keys, returns plain lists of colors, widths,
  and classification info. No tmap/mapgl dependency.

- [`gq_tmap_style()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_style.md)
  and
  [`gq_tmap_classes()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_classes.md)
  now accept name-based lookup: `gq_tmap_style(reg, "lake")` instead of
  `gq_tmap_style(reg$layers$lake)`. Classified layers return full
  [`tm_scale_categorical()`](https://r-tmap.github.io/tmap/reference/tm_scale_categorical.html)
  wiring — no manual color extraction needed. Backwards compatible with
  object-based calls.

- Add Neexdzii Kwa subbasin datasets: habitat, crossings, fish
  observations, falls.

- Rename `gq_reg_read_csv()` to
  [`gq_reg_custom()`](https://newgraphenvironment.github.io/gq/reference/gq_reg_custom.md)
  — describes what it does, not the file format.

- [`gq_style()`](https://newgraphenvironment.github.io/gq/reference/gq_style.md),
  [`gq_tmap_style()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_style.md),
  and
  [`gq_tmap_classes()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_classes.md)
  gain a `field` parameter to override the classification field name.
  Useful when data comes from an alternative source with a different
  column name (e.g., bcfishpass `barrier_status` vs WHSE
  `barrier_result_code`). No column renames needed in user code.

- [`gq_qgs_extract()`](https://newgraphenvironment.github.io/gq/reference/gq_qgs_extract.md)
  now handles QGIS grouped categories
  ([\#25](https://github.com/NewGraphEnvironment/gq/issues/25)).
  Categorized renderers that group multiple values under one symbol
  (e.g., Highway = RH1 + RH2 + RRP) are expanded into individual class
  entries. Previously only single-value categories were extracted.

- Add `inst/registry/xref_layers.csv` — cross-reference for layers with
  alternative data sources and different classification field names.

- Update composition vignette: all layer colors trace back to
  [`gq_reg_main()`](https://newgraphenvironment.github.io/gq/reference/gq_reg_main.md)
  via
  [`gq_style()`](https://newgraphenvironment.github.io/gq/reference/gq_style.md)
  and
  [`gq_tmap_style()`](https://newgraphenvironment.github.io/gq/reference/gq_tmap_style.md).
  No hardcoded hex values. Field mismatches handled via `field`
  parameter — no column renames.
