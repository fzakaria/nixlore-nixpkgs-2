From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: 3.5.2 -> 3.6.0.1
Date: Sat, 19 Nov 2022 12:23:55 +0000
Message-ID: <201730.c1320874585@nixpkgs.nixlore.dev>
In-Reply-To: <201730@nixpkgs.nixlore.dev>
References: <201730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201730#issuecomment-1320874585
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 201730` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python310Packages.worldengine
- python39Packages.worldengine
- worldengine-cli

  25 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- mysql-workbench
- paraview
- perl534Packages.Tirex
- perl536Packages.Tirex
- python310Packages.asf-search
- python310Packages.bsuite
- python310Packages.cartopy
- python310Packages.fiona
- python310Packages.geopandas
- python310Packages.osmnx
- python310Packages.plotnine
- python310Packages.rlax
- python310Packages.wktutils
- python39Packages.asf-search
- python39Packages.bsuite
- python39Packages.cartopy
- python39Packages.fiona
- python39Packages.geopandas
- python39Packages.osmnx
- python39Packages.plotnine
- python39Packages.rlax
- python39Packages.wktutils
- qgis-ltr
- t-rex

  34 packages built:

- cloudcompare
- entwine
- gdal (python310Packages.gdal)
- gmt
- gplates
- grass
- lerc
- libLAS
- mapcache
- mapnik
- mapproxy
- mapserver
- merkaartor
- openorienteering-mapper
- pdal
- postgresql11Packages.postgis
- postgresql12Packages.postgis
- postgresql13Packages.postgis
- postgresqlPackages.postgis (postgresql14Packages.postgis)
- postgresql15Packages.postgis
- python310Packages.pygmt
- python310Packages.python-mapnik
- python310Packages.rasterio
- python39Packages.gdal
- python39Packages.pygmt
- python39Packages.python-mapnik
- python39Packages.rasterio
- pytrainer
- qgis
- qlandkartegt
- qmapshack
- saga
- sumo
- udig
