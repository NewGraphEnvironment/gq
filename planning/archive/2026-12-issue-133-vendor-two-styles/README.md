# Issue #133: vendor dem_steep_identify and fire_perimeters_offline

Two QGIS styles were vendored from the upstream style store with `data-raw/styles_vendor.R`, byte for byte. There was no plan file: the change is one script's output and the text it made stale.

Three review rounds. The first two found counts and lists the two new styles made wrong, one of them inside the first round's own fix, so the third checked all 53 statements about the corpus against the files. Two that this change made wider were corrected; seven that were already false went to #136.
