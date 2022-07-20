From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Wed, 20 Jul 2022 18:13:28 +0000
Message-ID: <179406.c1190599945@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1190599945
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 179406` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- flatcam
- gnudatalanguage
- gplates
- merkaartor
- openorienteering-mapper
- pdal
- pdal_2_3
- python310Packages.basemap
- python310Packages.descartes
- python310Packages.mask-rcnn
- python310Packages.opensfm
- python310Packages.pygmt
- python39Packages.basemap
- python39Packages.descartes
- python39Packages.mask-rcnn
- python39Packages.opensfm
- python39Packages.pygmt
- saga

  35 packages failed to build:

- gdal (python310Packages.gdal)
- gmt
- grass
- libLAS
- mapcache
- mapnik
- mapproxy
- mapserver
- perl532Packages.Tirex
- perl534Packages.Tirex
- postgresql11Packages.postgis
- postgresql12Packages.postgis
- postgresql13Packages.postgis
- postgresqlPackages.postgis (postgresql14Packages.postgis)
- python310Packages.asf-search
- python310Packages.cartopy
- python310Packages.fiona
- python310Packages.geopandas
- python310Packages.osmnx
- python310Packages.python-mapnik
- python310Packages.rasterio
- python310Packages.wktutils
- worldengine-cli (python310Packages.worldengine)
- python39Packages.asf-search
- python39Packages.cartopy
- python39Packages.fiona
- python39Packages.gdal
- python39Packages.geopandas
- python39Packages.osmnx
- python39Packages.python-mapnik
- python39Packages.rasterio
- python39Packages.wktutils
- python39Packages.worldengine
- t-rex
- udig

  24 packages built:

- gdal_2
- haskellPackages.hgeos
- libgeotiff
- libspatialite
- python310Packages.aplpy
- python310Packages.flask-admin
- python310Packages.geoalchemy2
- python310Packages.owslib
- python310Packages.preprocess-cancellation
- python310Packages.pygeos
- python310Packages.pyosmium
- python310Packages.pyproj
- python310Packages.shapely
- python310Packages.spectral-cube
- python39Packages.aplpy
- python39Packages.flask-admin
- python39Packages.geoalchemy2
- python39Packages.owslib
- python39Packages.preprocess-cancellation
- python39Packages.pygeos
- python39Packages.pyosmium
- python39Packages.pyproj
- python39Packages.shapely
- python39Packages.spectral-cube
