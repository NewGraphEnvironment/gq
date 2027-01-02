# Extract inst/registry/reg_qgis_restoration.json from the QGIS template.
#
# Provenance for the restoration source registry. The source `.qgs` lives in the
# template package (`rfp`; it ships the Mergin/QGIS field templates), so
# regenerating requires it installed. This is a DEV-ONLY / build-time
# dependency — the committed JSON is the shipped source of truth, and gq
# consumers (tmap, mapgl, link) never need the template package or the `.qgs`. That decoupling is
# the point: gq owns the canonical styles; the template package owns the upstream project.
#
# Last extracted 2027-01-02 from the template repo's change after v0.133.0 that
# points conservancy's label at the column its layer holds, before that change
# merged upstream; earlier, 2026-11-28, from the change after v0.99.0 that adds
# the two park layers and drops the stream styles' data-defined colour, and from
# v0.94.0+3 after the
# extractor learned label fields, casing, overlay and layer opacity (#103).
# The version lives here and in the
# commit message, never in the JSON: the extractor writes only name, version and
# the template's basename, and the gated currency test re-extracts and compares
# the file, so a provenance field would make the two unequal forever.
#
# Run after changing the extractor (R/gq_qgs_extract.R) or the template, then
# rebuild the master registry with data-raw/reg_build_main.R:
#   Rscript data-raw/reg_extract_restoration.R
#   Rscript data-raw/reg_build_main.R

devtools::load_all()

# `RFP_TEMPLATE` points at a template in a SOURCE CHECKOUT of the template package, for the case
# this registry is regenerated against a style that has not been released yet.
# Without it `system.file()` resolves to the INSTALLED copy, which is routinely
# behind: when the trail style was added the installed copy was three releases
# old and its template carried no trail layer at all, so the extraction would
# have silently produced a registry missing the very layer it was run for.
qgs <- Sys.getenv("RFP_TEMPLATE", "")
if (nzchar(qgs)) {
  if (!file.exists(qgs)) {
    stop("RFP_TEMPLATE does not exist: ", qgs, call. = FALSE)
  }
  message("Using RFP_TEMPLATE (source checkout): ", qgs)
} else {
  qgs <- system.file("templates", "bcrestoration_mobile.qgs", package = "rfp")
  if (qgs == "") {
    stop(
      "the template package (the one system.file() names here) is not installed — needed only to regenerate this registry. ",
      "Install it, or set RFP_TEMPLATE to a checkout.",
      call. = FALSE
    )
  }
  message("Using the installed template package ", as.character(utils::packageVersion("rfp")),
          ": ", qgs)
}

reg <- gq_qgs_extract(qgs)

reg_json_write(reg, "inst/registry/reg_qgis_restoration.json")

message("reg_qgis_restoration.json built: ", length(reg$layers), " layers")
