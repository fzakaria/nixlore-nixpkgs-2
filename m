From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Mon, 11 Jan 2021 07:28:46 +0000
Message-ID: <108983.c757674169@nixpkgs.nixlore.dev>
In-Reply-To: <108983@nixpkgs.nixlore.dev>
References: <108983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983#issuecomment-757674169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108983` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- gplates
- grass
- pdal
- python37Packages.pygmt
- python38Packages.pygmt
- saga

  30 packages failed to build:

- bicgl
- ezminc
- neuron
- neuron-full
- neuron-mpi
- oobicpl
- openorienteering-mapper
- python37Packages.arviz
- python37Packages.cartopy
- python37Packages.geopandas
- python37Packages.neuron
- python37Packages.neuron-mpi
- python37Packages.osmnx
- python37Packages.pymc3
- python37Packages.python-mapnik
- python37Packages.worldengine
- python38Packages.arviz
- python38Packages.cartopy
- python38Packages.geopandas
- python38Packages.neuron
- python38Packages.neuron-mpi
- python38Packages.osmnx
- python38Packages.pymc3
- python38Packages.python-mapnik
- worldengine-cli (python38Packages.worldengine)
- python39Packages.cartopy
- python39Packages.neuron
- python39Packages.neuron-mpi
- python39Packages.python-mapnik
- python39Packages.worldengine

  50 packages built:

- EBTKS
- bicpl
- cdo
- conglomerate
- eccodes
- gdal (python38Packages.gdal)
- gdal_2
- gmt
- grib-api
- inormalize
- libLAS
- libminc
- mapnik
- mapproxy
- minc_tools
- minc_widgets
- mni_autoreg
- mpi
- n3
- netcdf
- netcdfcxx4
- netcdffortran
- perl530Packages.Tirex
- perl532Packages.Tirex
- postgresqlPackages.postgis (postgresql11Packages.postgis)
- python37Packages.boltztrap2
- python37Packages.eccodes
- python37Packages.fiona
- python37Packages.gdal
- python37Packages.h5netcdf
- python37Packages.labelbox
- python37Packages.netcdf4
- python37Packages.rasterio
- python37Packages.wrf-python
- python38Packages.boltztrap2
- python38Packages.eccodes
- python38Packages.fiona
- python38Packages.h5netcdf
- python38Packages.labelbox
- python38Packages.netcdf4
- python38Packages.rasterio
- python38Packages.wrf-python
- python39Packages.boltztrap2
- python39Packages.eccodes
- python39Packages.fiona
- python39Packages.gdal
- python39Packages.h5netcdf
- python39Packages.labelbox
- python39Packages.netcdf4
- python39Packages.rasterio
