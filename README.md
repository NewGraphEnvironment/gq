# gq <img src="man/figures/logo.png" align="right" height="139" alt="gq hex sticker" />

<!-- badges: start -->
[![Lifecycle: experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
<!-- badges: end -->

> One set of map styles for QGIS field projects, report figures and web maps

gq keeps the map styles of New Graph's QGIS field projects in one registry and hands them to the other tools a map is drawn with: tmap for figures in reports and MapLibre GL for web maps. A crossing classed as a barrier is the same red in the field project, the report and the web map, so the maps behind fish passage and restoration planning read the same wherever they are seen. Change a style in the registry and every map that reads it follows.

<img src="man/figures/readme-map.png" alt="Map of the Bittner Creek watershed near Prince George showing streams, lakes, roads, railway and PSCIS fish passage assessments coloured by barrier status, with a legend, scale bar and an inset locating the watershed in British Columbia" width="100%" />

*PSCIS fish passage assessments in the Bittner Creek watershed, classified by barrier status. The crossings, roads and lakes are drawn straight from the gq registry, and the streams and railway take their colours from it; the code is in the [Getting started](https://www.newgraphenvironment.com/gq/articles/gq-intro.html) article.*

## Installation

```r
pak::pak("NewGraphEnvironment/gq")
```

gq is under active development and its functions change between releases (see [NEWS](https://www.newgraphenvironment.com/gq/news/index.html)). Pin a release for reproducible work: `pak::pak("NewGraphEnvironment/gq@vX.Y.Z")`.

## Example

Load the registry once, then ask for a layer's style by name. For tmap, a style comes back as arguments for `do.call()`:

```r
library(gq)
reg <- gq_reg_main()

gq_tmap_style(reg, "lake")
#> $fill
#> [1] "#dcecf4"
#>
#> $fill_alpha
#> [1] 0.7
#>
#> $col
#> [1] "#1f78b4"
#>
#> $lwd
#> [1] 0.2

# tm_shape(lakes) + do.call(tm_polygons, gq_tmap_style(reg, "lake"))
```

A classified layer carries a colour for each class, and the same registry builds a MapLibre GL expression with `gq_mapgl_classes()`:

```r
gq_tmap_classes(reg, "crossings_pscis_assessment")$values
#>   BARRIER  PASSABLE POTENTIAL   UNKNOWN
#> "#ca3c3c" "#33a02c" "#ff7f00" "#bf2ac4"
```

For QGIS itself, `gq_style_qml()` returns the path to the QGIS style file itself, with nothing lost in translation. A layer defined in your own registry CSV gets a QML from `gq_qgis_style()`, which `gq_gpkg_style_write()` stores in a GeoPackage so the layer opens in QGIS already styled.

## Learn more

- [Getting started](https://www.newgraphenvironment.com/gq/articles/gq-intro.html): the registry, a tmap map and a MapLibre GL map of Bittner Creek, and extracting styles from a QGIS project.
- [Map composition with gq and tmap](https://www.newgraphenvironment.com/gq/articles/gq-tmap-composition.html): a full report map with basemap, legend, scale bar, logo and keymap, for a Neexdzii Kwa subbasin.
- [Web maps with gq and mapgl](https://www.newgraphenvironment.com/gq/articles/gq-mapgl-composition.html): interactive maps with a layer switch, legends and popups, for the same subbasin.
- [Function reference](https://www.newgraphenvironment.com/gq/reference/)

## Ecosystem

<!-- BEGIN ecosystem.yml -->
<!-- Generated from the source registry; edit the registry, not this block. -->

| Package | Role |
|---|---|
| [link](https://www.newgraphenvironment.com/link/) | Build, compare and test fish habitat and access models, every fish habitat definition editable |
| [fresh](https://www.newgraphenvironment.com/fresh/) | Splits streams at barriers, classifies habitat by species, traces what's upstream |
| [wet](https://www.newgraphenvironment.com/wet/) | Typical flow in nearly every stream, tested against gauges; station flow and temperature |
| [flooded](https://www.newgraphenvironment.com/flooded/) | Maps floodplains from terrain: the valley floor a river can spread across |
| [drift](https://www.newgraphenvironment.com/drift/) | Maps what changed in land cover, where and when, in a floodplain or any area, from free satellite maps or your own |
| [fly](https://www.newgraphenvironment.com/fly/) | Puts BC's historic airphotos back on the map from free thumbnails |
| [cd](https://www.newgraphenvironment.com/cd/) | How far any BC watershed's climate has shifted from your chosen baseline |
| [knowledge](https://www.newgraphenvironment.com/knowledge/) | Starts from each species' life history and tunes its fish habitat definitions from where sampling did and did not catch it |
| [floodplains](https://www.newgraphenvironment.com/floodplains/) | Maps BC's floodplains and how the land in them changed, one watershed group at a time |
| [crate](https://www.newgraphenvironment.com/crate/) | Canonical schemas for data that changes shape, and provenance receipts for outputs |
| [peek](https://www.newgraphenvironment.com/peek/) | Turns detection records from any survey into what was there and how often it was missed |
| [stac_floodplains_bc](https://www.newgraphenvironment.com/stac_floodplains_bc/) | Floodplains and land-cover change, a screen for where to look; by watershed group |
<!-- END ecosystem.yml -->

## Data and methods it builds on

Most registry styles are extracted from New Graph's QGIS field project templates by `gq_qgs_extract()`, which reads the project's XML; the rest are curated by hand. The bundled example data comes from the [BC Freshwater Atlas](https://www2.gov.bc.ca/gov/content/data/geographic-data-services/topographic-data/freshwater) (streams, lakes and watersheds), the Digital Road Atlas (roads) and the [BC Data Catalogue](https://catalogue.data.gov.bc.ca/) (railway and PSCIS assessments), and the Neexdzii Kwa set adds modelled habitat and crossings from [bcfishpass](https://smnorris.github.io/bcfishpass/). Watersheds are delineated with [fwapg](https://smnorris.github.io/fwapg/). The rest of the Bittner Creek set is fetched over the web, and the Neexdzii Kwa set was queried from a database built with fwapg and bcfishpass. Basemap tiles are fetched with [maptiles](https://CRAN.R-project.org/package=maptiles), and each tile layer carries its provider's credit for the map.

## Citation

```r
citation("gq")
```

## License

MIT (see [`LICENSE`](https://github.com/NewGraphEnvironment/gq/blob/main/LICENSE)).
