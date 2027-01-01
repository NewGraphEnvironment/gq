# research

What is now *known* — a settled method, a measured fact about an external system, an
established absence — kept so nobody re-derives it. Not a work log: the story of one
issue lives in `planning/archive/<issue>/`, and the numbers live with the run that
produced them.

Naming: `<topic>.md`, revised in place, from 2026-09-07. `git log --follow` is the
version record; each file carries its own provenance line under the H1.

| file | covers |
|---|---|
| [`rfp_layer_sourcing.md`](rfp_layer_sourcing.md) | How the template package resolves and fetches a project's layers, and what gq's `source_type` / `source_layer` columns actually drive. Why an unknown `source_type` is dropped silently, why `source_layer` is a three-repo coupling, and how to probe the `newgraph` bucket without credentials |
| [`vendored_artifacts.md`](vendored_artifacts.md) | What gq copies from the template package (four rosters and the QML corpus), who owns each, how `test-vendored_currency.R` catches a stale copy and why it sorts by radix, and what the QML corpus can and cannot be checked for without a database |
| [`qgis_symbology_xml.md`](qgis_symbology_xml.md) | Where a `.qgs` or `.qlr` writes each label and symbol property the extractor reads (label source, weight scales, halo nesting, units, enabled layers, ticks, casing, layer opacity), and what tmap 4.4 and MapLibre make of size, halo, offset and dash units |
| [`fwa_watershed_at_mouth.md`](fwa_watershed_at_mouth.md) | Why `fwa_watershedatmeasure()` at a creek's mouth can include the receiving river's corridor, how to detect it (river polygon area inside the result) and the measure that avoids it (first segment outside every river polygon, plus 1 m) |

## Related work

- the template package — the consumer; `inst/scripts/rfp_source_aws.sh` and
  `R/rfp_project_create.R` are the code the above describes
- the weekly database dump, run outside this repo, is what stages the objects gq's `aws`
  rows name

`research/` is excluded from the tarball via `^research$` in `.Rbuildignore`. gq is a
**public** repo, so anything here is world-readable: report findings from client work
aggregated, never by the names of who it was for.
