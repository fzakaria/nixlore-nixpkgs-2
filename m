From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proj: 9.2.0 -> 9.2.1
Date: Wed, 16 Aug 2023 03:18:52 +0000
Message-ID: <243427.c1679900335@nixpkgs.nixlore.dev>
In-Reply-To: <243427@nixpkgs.nixlore.dev>
References: <243427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243427#issuecomment-1679900335
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 243427` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- perl534Packages.Tirex
- python310Packages.rlax
- python310Packages.rlax.dist
- python310Packages.worldengine
- python310Packages.worldengine.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- worldengine-cli
- worldengine-cli.dist

  27 packages failed to build:

- cloudcompare
- gplates
- grass
- mysql-workbench
- osmscout-server
- paraview
- python310Packages.cartopy
- python310Packages.cartopy.dist
- python310Packages.opensfm
- python310Packages.opensfm.dist
- python310Packages.osmnx
- python310Packages.osmnx.dist
- python310Packages.python-mapnik
- python310Packages.python-mapnik.dist
- python310Packages.rasterio
- python310Packages.rasterio.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.opensfm
- python311Packages.opensfm.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- qgis
- qgis-ltr
- sumo
- t-rex
- valhalla

  117 packages built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- entwine
- gdal (python310Packages.gdal)
- gmt
- gnudatalanguage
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
- octavePackages.mapping
- octavePackages.octproj
- openorienteering-mapper
- osm2pgsql
- pdal
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- postgresql11JitPackages.postgis
- postgresql11JitPackages.postgis.doc
- postgresql11Packages.postgis
- postgresql11Packages.postgis.doc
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
- proj
- proj.dev
- python310Packages.basemap
- python310Packages.basemap.dist
- python310Packages.bsuite
- python310Packages.bsuite.dist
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
- python310Packages.owslib
- python310Packages.owslib.dist
- python310Packages.plotnine
- python310Packages.plotnine.dist
- python310Packages.pygmt
- python310Packages.pygmt.dist
- python310Packages.pyproj
- python310Packages.pyproj.dist
- python310Packages.wktutils
- python310Packages.wktutils.dist
- python310Packages.wrf-python
- python310Packages.wrf-python.dist
- python311Packages.basemap
- python311Packages.basemap.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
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
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.owslib
- python311Packages.owslib.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.pyproj
- python311Packages.pyproj.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python311Packages.wrf-python
- python311Packages.wrf-python.dist
- pytrainer
- pytrainer.dist
- qmapshack
- saga
- spatialite_gui
- spatialite_tools
- survex
- therion
- tunnelx
- udig
- vpv
- xastir
