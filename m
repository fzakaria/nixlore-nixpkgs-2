From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Tue, 26 Apr 2022 16:28:37 +0000
Message-ID: <164879.c1110003233@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1110003233
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 164879` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- gplates
- merkaartor
- openorienteering-mapper
- python310Packages.basemap
- python39Packages.basemap

  30 packages failed to build:

- gdal (python39Packages.gdal)
- gnudatalanguage
- grass
- libLAS
- mapcache
- mapproxy
- mapserver
- octavePackages.octproj
- postgresql11Packages.postgis
- postgresql12Packages.postgis
- postgresql13Packages.postgis
- postgresql14Packages.postgis
- python310Packages.cartopy
- python310Packages.geopandas
- python310Packages.opensfm
- python310Packages.osmnx
- python310Packages.owslib
- python310Packages.pyproj
- python310Packages.rasterio
- python39Packages.cartopy
- python39Packages.fiona
- python39Packages.geopandas
- python39Packages.opensfm
- python39Packages.osmnx
- python39Packages.owslib
- python39Packages.pyproj
- python39Packages.rasterio
- python39Packages.worldengine
- sumo
- t-rex

  11 packages built:

- gdal_2
- libgeotiff
- libspatialite
- osm2pgsql
- proj
- python310Packages.fiona
- python310Packages.gdal
- python310Packages.python-mapnik
- python310Packages.worldengine
- python39Packages.python-mapnik
- survex
