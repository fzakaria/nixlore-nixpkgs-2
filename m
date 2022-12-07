From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 9.1.0 -> 9.1.1
Date: Wed, 07 Dec 2022 20:04:00 +0000
Message-ID: <204148.c1341523163@nixpkgs.nixlore.dev>
In-Reply-To: <204148@nixpkgs.nixlore.dev>
References: <204148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204148#issuecomment-1341523163
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 204148` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- octavePackages.octproj
- python310Packages.worldengine
- python39Packages.worldengine
- qgis
- qgis-ltr
- worldengine-cli

  15 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- gplates
- mysql-workbench
- perl534Packages.Tirex
- perl536Packages.Tirex
- python310Packages.cartopy
- python310Packages.opensfm
- python310Packages.python-mapnik
- python310Packages.rlax
- python39Packages.bsuite
- python39Packages.cartopy
- python39Packages.opensfm
- python39Packages.rlax
- t-rex

  62 packages built:

- entwine
- gdal (python310Packages.gdal)
- gmt
- gnudatalanguage
- grass
- libLAS
- libgeotiff
- librasterlite2
- libspatialite
- mapcache
- mapnik
- mapproxy
- mapserver
- merkaartor
- openorienteering-mapper
- osm2pgsql
- osmscout-server
- paraview
- pdal
- postgresql11Packages.postgis
- postgresql12Packages.postgis
- postgresql13Packages.postgis
- postgresqlPackages.postgis (postgresql14Packages.postgis)
- postgresql15Packages.postgis
- proj
- python310Packages.asf-search
- python310Packages.basemap
- python310Packages.bsuite
- python310Packages.fiona
- python310Packages.geopandas
- python310Packages.osmnx
- python310Packages.owslib
- python310Packages.plotnine
- python310Packages.pygmt
- python310Packages.pyproj
- python310Packages.rasterio
- python310Packages.wktutils
- python310Packages.wrf-python
- python39Packages.asf-search
- python39Packages.basemap
- python39Packages.fiona
- python39Packages.gdal
- python39Packages.geopandas
- python39Packages.osmnx
- python39Packages.owslib
- python39Packages.plotnine
- python39Packages.pygmt
- python39Packages.pyproj
- python39Packages.python-mapnik
- python39Packages.rasterio
- python39Packages.wktutils
- python39Packages.wrf-python
- pytrainer
- qmapshack
- saga
- spatialite_gui
- spatialite_tools
- sumo
- survex
- udig
- valhalla
- xastir
