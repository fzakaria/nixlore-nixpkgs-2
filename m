From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proj: 9.1.1 -> 9.2.0
Date: Mon, 13 Mar 2023 01:25:18 +0000
Message-ID: <220067.c1465370191@nixpkgs.nixlore.dev>
In-Reply-To: <220067@nixpkgs.nixlore.dev>
References: <220067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220067#issuecomment-1465370191
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 220067` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- octavePackages.octproj
- python310Packages.rlax
- python310Packages.worldengine
- python311Packages.worldengine
- worldengine-cli
- xastir

  12 packages failed to build:

- mapcache
- paraview
- perl534Packages.Tirex
- perl536Packages.Tirex
- python310Packages.cartopy
- python310Packages.opensfm
- python311Packages.cartopy
- python311Packages.plotnine
- python311Packages.python-mapnik
- qgis
- qgis-ltr
- t-rex

  66 packages built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- entwine
- gdal (python310Packages.gdal)
- gmt
- gnudatalanguage
- gplates
- grass
- haskellPackages.hgdal
- libLAS
- libgeotiff
- librasterlite2
- libspatialite
- mapnik
- mapproxy
- mapserver
- merkaartor
- mysql-workbench
- openorienteering-mapper
- osm2pgsql
- osmscout-server
- pdal
- postgresql11Packages.postgis
- postgresql12Packages.postgis
- postgresql13Packages.postgis
- postgresqlPackages.postgis (postgresql14Packages.postgis)
- postgresql15Packages.postgis
- proj
- python310Packages.basemap
- python310Packages.bsuite
- python310Packages.fiona
- python310Packages.folium
- python310Packages.geopandas
- python310Packages.labelbox
- python310Packages.osmnx
- python310Packages.owslib
- python310Packages.plotnine
- python310Packages.pygmt
- python310Packages.pyproj
- python310Packages.python-mapnik
- python310Packages.rasterio
- python310Packages.wktutils
- python310Packages.wrf-python
- python311Packages.basemap
- python311Packages.fiona
- python311Packages.folium
- python311Packages.gdal
- python311Packages.geopandas
- python311Packages.labelbox
- python311Packages.opensfm
- python311Packages.osmnx
- python311Packages.owslib
- python311Packages.pygmt
- python311Packages.pyproj
- python311Packages.rasterio
- python311Packages.wktutils
- python311Packages.wrf-python
- pytrainer
- qmapshack
- saga
- spatialite_gui
- spatialite_tools
- sumo
- survex
- udig
- valhalla
