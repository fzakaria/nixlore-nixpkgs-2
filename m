From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Thu, 28 Apr 2022 18:41:16 +0000
Message-ID: <164879.c1112540450@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1112540450
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 164879` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- gplates
- merkaartor
- pdal
- python310Packages.basemap
- python310Packages.pygmt
- python39Packages.basemap
- python39Packages.pygmt
- saga

  8 packages failed to build:

- gnudatalanguage
- openorienteering-mapper
- python310Packages.cartopy
- python310Packages.osmnx
- python310Packages.rasterio
- python39Packages.cartopy
- python39Packages.osmnx
- python39Packages.rasterio

  34 packages built:

- gdal (python39Packages.gdal)
- gdal_2
- gmt
- grass
- libLAS
- libgeotiff
- libspatialite
- mapcache
- mapproxy
- mapserver
- osm2pgsql
- postgresql11Packages.postgis
- postgresql12Packages.postgis
- postgresqlPackages.postgis (postgresql13Packages.postgis)
- postgresql14Packages.postgis
- proj
- python310Packages.fiona
- python310Packages.gdal
- python310Packages.geopandas
- python310Packages.opensfm
- python310Packages.owslib
- python310Packages.pyproj
- python310Packages.python-mapnik
- python310Packages.worldengine
- python39Packages.fiona
- python39Packages.geopandas
- python39Packages.opensfm
- python39Packages.owslib
- python39Packages.pyproj
- python39Packages.python-mapnik
- worldengine-cli (python39Packages.worldengine)
- survex
- t-rex
- udig
