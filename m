From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proj: Patch test OPEN_MAX limit assumption
Date: Wed, 10 Nov 2021 21:01:51 +0000
Message-ID: <145371.c965742673@nixpkgs.nixlore.dev>
In-Reply-To: <145371@nixpkgs.nixlore.dev>
References: <145371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145371#issuecomment-965742673
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 145371` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- grass
- pdal
- python38Packages.pygmt
- python39Packages.basemap
- python39Packages.pygmt
- saga

  4 packages failed to build:

- gnudatalanguage
- gplates
- merkaartor
- openorienteering-mapper

  34 packages built:

- gdal (python39Packages.gdal)
- gdal_2
- gmt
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
- python38Packages.basemap
- python38Packages.cartopy
- python38Packages.fiona
- python38Packages.gdal
- python38Packages.geopandas
- python38Packages.osmnx
- python38Packages.owslib
- python38Packages.pyproj
- python38Packages.rasterio
- python38Packages.worldengine
- python39Packages.cartopy
- python39Packages.fiona
- python39Packages.geopandas
- python39Packages.osmnx
- python39Packages.owslib
- python39Packages.pyproj
- python39Packages.rasterio
- worldengine-cli (python39Packages.worldengine)
- udig
