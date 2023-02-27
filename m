From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcdf-cxx4: during tests, use netcdf's installed plugins
Date: Mon, 27 Feb 2023 22:40:50 +0000
Message-ID: <218675.c1447223656@nixpkgs.nixlore.dev>
In-Reply-To: <218675@nixpkgs.nixlore.dev>
References: <218675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218675#issuecomment-1447223656
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 218675` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- ezminc
- python310Packages.rlax
- python310Packages.worldengine
- python311Packages.worldengine

  11 packages failed to build:

- gplates
- mapcache
- mysql-workbench
- perl534Packages.Tirex
- perl536Packages.Tirex
- python310Packages.arviz
- python310Packages.pymc
- python310Packages.sunpy
- python311Packages.plotnine
- python311Packages.python-mapnik
- t-rex

  85 packages built:

- EBTKS
- apacheHttpdPackages.mod_tile
- bicgl
- bicpl
- cdo
- cloudcompare
- conglomerate
- eccodes
- entwine
- gdal (python310Packages.gdal)
- gmt
- gnudatalanguage
- grass
- inormalize
- libLAS
- libminc
- mapnik
- mapproxy
- mapserver
- merkaartor
- minc_tools
- minc_widgets
- mni_autoreg
- n3
- nco
- ncview
- netcdf
- netcdf-mpi
- netcdfcxx4
- netcdffortran
- octavePackages.ncarray
- octavePackages.netcdf
- octopus
- oobicpl
- openorienteering-mapper
- ovito
- paraview
- pdal
- postgresql11Packages.postgis
- postgresql12Packages.postgis
- postgresql13Packages.postgis
- postgresql14Packages.postgis
- postgresql15Packages.postgis
- pymol
- python310Packages.boltztrap2
- python310Packages.bsuite
- python310Packages.cartopy
- python310Packages.datashader
- python310Packages.eccodes
- python310Packages.fiona
- python310Packages.folium
- python310Packages.geopandas
- python310Packages.h5netcdf
- python310Packages.meshio
- python310Packages.netcdf4
- python310Packages.osmnx
- python310Packages.plotnine
- python310Packages.pygmt
- python310Packages.python-mapnik
- python310Packages.rasterio
- python310Packages.sfepy
- python310Packages.wktutils
- python310Packages.wrf-python
- python311Packages.boltztrap2
- python311Packages.cartopy
- python311Packages.eccodes
- python311Packages.fiona
- python311Packages.folium
- python311Packages.gdal
- python311Packages.geopandas
- python311Packages.h5netcdf
- python311Packages.meshio
- python311Packages.netcdf4
- python311Packages.osmnx
- python311Packages.pygmt
- python311Packages.rasterio
- python311Packages.wktutils
- python311Packages.wrf-python
- pytrainer
- qgis
- qgis-ltr
- qmapshack
- saga
- sumo
- udig
