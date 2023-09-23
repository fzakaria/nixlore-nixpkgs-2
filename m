From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.2.1 -> 9.3.0
Date: Sat, 23 Sep 2023 11:54:51 +0000
Message-ID: <256027.c1732292340@nixpkgs.nixlore.dev>
In-Reply-To: <256027@nixpkgs.nixlore.dev>
References: <256027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256027#issuecomment-1732292340
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 256027` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- postgresql11JitPackages.postgis
- postgresql11JitPackages.postgis.doc
- postgresql11Packages.postgis
- postgresql11Packages.postgis.doc
- python310Packages.rlax
- python310Packages.rlax.dist
- python310Packages.worldengine
- python310Packages.worldengine.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- t-rex
- worldengine-cli
- worldengine-cli.dist

  12 packages failed to build:

- python310Packages.opensfm
- python310Packages.opensfm.dist
- python310Packages.python-mapnik
- python310Packages.python-mapnik.dist
- python311Packages.opensfm
- python311Packages.opensfm.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist

  134 packages built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- entwine
- gdal (python310Packages.gdal)
- gdalMinimal
- gmt
- gnudatalanguage
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- libLAS
- libgeotiff
- libgeotiff.dev
- librasterlite2
- libspatialite
- libspatialite.dev
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mysql-workbench
- octavePackages.mapping
- octavePackages.octproj
- openorienteering-mapper
- osm2pgsql
- osmscout-server
- paraview
- pdal
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- postgresql12JitPackages.postgis
- postgresql12JitPackages.postgis.doc
- postgresql12Packages.postgis
- postgresql12Packages.postgis.doc
- postgresql13JitPackages.postgis
- postgresql13JitPackages.postgis.doc
- postgresql13Packages.postgis
- postgresql13Packages.postgis.doc
- postgresqlJitPackages.postgis (postgresql14JitPackages.postgis)
- postgresqlJitPackages.postgis.doc (postgresql14JitPackages.postgis.doc)
- postgresqlPackages.postgis (postgresql14Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql14Packages.postgis.doc)
- postgresql15JitPackages.postgis
- postgresql15JitPackages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16JitPackages.postgis
- postgresql16JitPackages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- proj
- proj.dev
- python310Packages.basemap
- python310Packages.basemap.dist
- python310Packages.bsuite
- python310Packages.bsuite.dist
- python310Packages.cartopy
- python310Packages.cartopy.dist
- python310Packages.django-bootstrap4
- python310Packages.django-bootstrap4.dist
- python310Packages.fiona
- python310Packages.fiona.dist
- python310Packages.folium
- python310Packages.folium.dist
- python310Packages.geopandas
- python310Packages.geopandas.dist
- python310Packages.labelbox
- python310Packages.labelbox.dist
- python310Packages.osmnx
- python310Packages.osmnx.dist
- python310Packages.owslib
- python310Packages.owslib.dist
- python310Packages.plotnine
- python310Packages.plotnine.dist
- python310Packages.pygmt
- python310Packages.pygmt.dist
- python310Packages.pyproj
- python310Packages.pyproj.dist
- python310Packages.rasterio
- python310Packages.rasterio.dist
- python310Packages.wktutils
- python310Packages.wktutils.dist
- python310Packages.wrf-python
- python310Packages.wrf-python.dist
- python311Packages.basemap
- python311Packages.basemap.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.gdal
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.labelbox
- python311Packages.labelbox.dist
- python311Packages.owslib
- python311Packages.owslib.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.pyproj
- python311Packages.pyproj.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python311Packages.wrf-python
- python311Packages.wrf-python.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- spatialite_gui
- spatialite_tools
- sumo
- survex
- therion
- tunnelx
- udig
- valhalla
- vpv
- xastir
