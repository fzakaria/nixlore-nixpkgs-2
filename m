From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libpqxx:_7.7.0_=E2=86=92_7.7.5?=
Date: Sun, 03 Dec 2023 23:40:40 +0000
Message-ID: <242107.c1837640671@nixpkgs.nixlore.dev>
In-Reply-To: <242107@nixpkgs.nixlore.dev>
References: <242107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242107#issuecomment-1837640671
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 242107` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- perl534Packages.Tirex
- postgresql11JitPackages.postgis
- postgresql11Packages.postgis
- python310Packages.tiledb
- python310Packages.tiledb.dist
- python310Packages.worldengine
- python310Packages.worldengine.dist
- python311Packages.tiledb
- python311Packages.tiledb.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- t-rex
- worldengine-cli
- worldengine-cli.dist

  14 packages failed to build:

- python310Packages.bsuite
- python310Packages.bsuite.dist
- python310Packages.plotnine
- python310Packages.plotnine.dist
- python310Packages.python-mapnik
- python310Packages.python-mapnik.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist

  88 packages built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- entwine
- gdal (python311Packages.gdal)
- gmt
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- hydra_unstable
- libLAS
- libpqxx
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mysql-workbench
- octavePackages.mapping
- openorienteering-mapper
- paraview
- pdal
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- postgresql12JitPackages.postgis
- postgresql12JitPackages.postgis.doc
- postgresql12Packages.postgis
- postgresql12Packages.postgis.doc
- postgresql13JitPackages.postgis
- postgresql13JitPackages.postgis.doc
- postgresql13Packages.postgis
- postgresql13Packages.postgis.doc
- postgresql14JitPackages.postgis
- postgresql14JitPackages.postgis.doc
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresqlJitPackages.postgis (postgresql15JitPackages.postgis)
- postgresqlJitPackages.postgis.doc (postgresql15JitPackages.postgis.doc)
- postgresqlPackages.postgis (postgresql15Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql15Packages.postgis.doc)
- python310Packages.cartopy
- python310Packages.cartopy.dist
- python310Packages.django-bootstrap4
- python310Packages.django-bootstrap4.dist
- python310Packages.fiona
- python310Packages.fiona.dist
- python310Packages.folium
- python310Packages.folium.dist
- python310Packages.gdal
- python310Packages.geopandas
- python310Packages.geopandas.dist
- python310Packages.osmnx
- python310Packages.osmnx.dist
- python310Packages.pygmt
- python310Packages.pygmt.dist
- python310Packages.rasterio
- python310Packages.rasterio.dist
- python310Packages.wktutils
- python310Packages.wktutils.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- sumo
- tiledb
- udig
- vpv

All breakages are present on master
