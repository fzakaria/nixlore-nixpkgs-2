From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: enable tests
Date: Sun, 03 Apr 2022 17:42:52 +0000
Message-ID: <166012.c1086915724@nixpkgs.nixlore.dev>
In-Reply-To: <166012@nixpkgs.nixlore.dev>
References: <166012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166012#issuecomment-1086915724
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 166012` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gplates
- merkaartor
- openorienteering-mapper

  30 packages failed to build:

- gdal (python39Packages.gdal)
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
- postgresql14Packages.postgis
- python310Packages.cartopy
- python310Packages.fiona
- python310Packages.gdal
- python310Packages.geopandas
- python310Packages.osmnx
- python310Packages.python-mapnik
- python310Packages.rasterio
- python310Packages.worldengine
- python39Packages.cartopy
- python39Packages.fiona
- python39Packages.geopandas
- python39Packages.osmnx
- python39Packages.python-mapnik
- python39Packages.rasterio
- python39Packages.worldengine
- sumo
- t-rex
