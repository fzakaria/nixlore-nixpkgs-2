From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.7.1 -> 3.7.2
Date: Sun, 17 Sep 2023 10:05:22 +0000
Message-ID: <255535.c1722441954@nixpkgs.nixlore.dev>
In-Reply-To: <255535@nixpkgs.nixlore.dev>
References: <255535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255535#issuecomment-1722441954
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 255535` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  60 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- entwine
- gdalMinimal
- gmt
- gplates
- grass
- mapnik
- mysql-workbench
- paraview
- pdal
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- postgresql13JitPackages.postgis
- postgresql13JitPackages.postgis.doc
- postgresqlPackages.postgis (postgresql14Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql14Packages.postgis.doc)
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- python310Packages.osmnx
- python310Packages.osmnx.dist
- python310Packages.pygmt
- python310Packages.pygmt.dist
- python310Packages.python-mapnik
- python310Packages.python-mapnik.dist
- python310Packages.rasterio
- python310Packages.rasterio.dist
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
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- sumo
- udig

  40 packages built:

- gdal (python310Packages.gdal)
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- libLAS
- mapcache
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- octavePackages.mapping
- openorienteering-mapper
- postgresql12JitPackages.postgis
- postgresql12JitPackages.postgis.doc
- postgresql12Packages.postgis
- postgresql12Packages.postgis.doc
- postgresql13Packages.postgis
- postgresql13Packages.postgis.doc
- postgresqlJitPackages.postgis (postgresql14JitPackages.postgis)
- postgresqlJitPackages.postgis.doc (postgresql14JitPackages.postgis.doc)
- postgresql15JitPackages.postgis
- postgresql15JitPackages.postgis.doc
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
- python310Packages.plotnine
- python310Packages.plotnine.dist
- python310Packages.wktutils
- python310Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- vpv
