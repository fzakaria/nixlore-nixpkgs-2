From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf: disable tests on aarch64-darwin
Date: Tue, 12 Apr 2022 03:16:36 +0000
Message-ID: <167487.c1095912051@nixpkgs.nixlore.dev>
In-Reply-To: <167487@nixpkgs.nixlore.dev>
References: <167487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167487#issuecomment-1095912051
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 167487` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- ezminc
- gplates
- merkaartor
- openorienteering-mapper
- ovito

  35 packages failed to build:

- EBTKS
- eccodes
- gnudatalanguage
- grass
- inormalize
- libLAS
- mapnik
- mapproxy
- minc_widgets
- n3
- netcdffortran
- octavePackages.ncarray
- octavePackages.netcdf
- perl532Packages.Tirex
- perl534Packages.Tirex
- pymol
- python310Packages.cartopy
- python310Packages.eccodes
- python310Packages.geopandas
- python310Packages.osmnx
- python310Packages.rasterio
- python310Packages.sfepy
- python310Packages.sunpy
- python310Packages.wrf-python
- python39Packages.arviz
- python39Packages.cartopy
- python39Packages.eccodes
- python39Packages.geopandas
- python39Packages.osmnx
- python39Packages.pymc3
- python39Packages.rasterio
- python39Packages.sfepy
- python39Packages.sunpy
- python39Packages.wrf-python
- sumo

  35 packages built:

- bicgl
- bicpl
- cdo
- conglomerate
- gdal (python39Packages.gdal)
- gdal_2
- libminc
- mapcache
- mapserver
- minc_tools
- mni_autoreg
- ncview
- netcdf
- netcdfcxx4
- oobicpl
- postgresql11Packages.postgis
- postgresql12Packages.postgis
- postgresql13Packages.postgis
- postgresql14Packages.postgis
- python310Packages.boltztrap2
- python310Packages.fiona
- python310Packages.gdal
- python310Packages.h5netcdf
- python310Packages.meshio
- python310Packages.netcdf4
- python310Packages.python-mapnik
- python310Packages.worldengine
- python39Packages.boltztrap2
- python39Packages.fiona
- python39Packages.h5netcdf
- python39Packages.meshio
- python39Packages.netcdf4
- python39Packages.python-mapnik
- python39Packages.worldengine
- t-rex
