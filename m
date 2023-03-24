From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tiledb: 2.3.3 -> 2.8.3, spdlog: 1.10.0 -> 1.11.0, spdlog_0: remove
Date: Fri, 24 Mar 2023 07:28:41 +0000
Message-ID: <222632.c1482370390@nixpkgs.nixlore.dev>
In-Reply-To: <222632@nixpkgs.nixlore.dev>
References: <222632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222632#issuecomment-1482370390
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 222632` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- qlandkartegt

  59 packages failed to build:

- irods
- irods-icommands
- lizardfs
- mapcache
- openroad
- perl534Packages.Tirex
- perl534Packages.Tirex.devdoc
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- poac
- pynitrokey
- pynitrokey.dist
- python310Packages.cartopy
- python310Packages.cartopy.dist
- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-aer.dist
- python310Packages.qiskit-finance
- python310Packages.qiskit-finance.dist
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ibmq-provider.dist
- python310Packages.qiskit-ignis
- python310Packages.qiskit-ignis.dist
- python310Packages.qiskit-nature
- python310Packages.qiskit-nature.dist
- python310Packages.qiskit-optimization
- python310Packages.qiskit-optimization.dist
- python310Packages.qiskit.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python310Packages.tiledb
- python310Packages.tiledb.dist
- worldengine-cli (python310Packages.worldengine)
- worldengine-cli.dist (python310Packages.worldengine.dist)
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.pc-ble-driver-py
- python311Packages.pc-ble-driver-py.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.qiskit-aer
- python311Packages.qiskit-aer.dist
- python311Packages.qiskit-finance
- python311Packages.qiskit-finance.dist
- python311Packages.qiskit-ibmq-provider
- python311Packages.qiskit-ibmq-provider.dist
- python311Packages.qiskit-ignis
- python311Packages.qiskit-ignis.dist
- python311Packages.qiskit-nature
- python311Packages.qiskit-nature.dist
- python311Packages.qiskit-optimization
- python311Packages.qiskit-optimization.dist
- python311Packages.tiledb
- python311Packages.tiledb.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- t-rex

  133 packages built:

- aitrack
- ananicy-cpp
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- bear
- cherrytree
- cloudcompare
- coeurl
- cryfs
- entwine
- far2l
- gdal (python310Packages.gdal)
- gerbera
- gmt
- gnss-sdr
- gnuradio
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradioPackages.gnuradio
- gplates
- grass
- hal-hardware-analyzer
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- iptsd
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-sftp
- kodiPackages.visualization-waveform
- libLAS
- libsForQt5.plasma-vault (plasma5Packages.plasma-vault)
- lokinet
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- micromamba
- mtxclient
- mysql-workbench
- nheko
- nrfutil
- nrfutil.dist
- octavePackages.mapping
- openorienteering-mapper
- paraview
- pc-ble-driver
- pdal
- postgresql11Packages.postgis
- postgresql11Packages.postgis.doc
- postgresql12Packages.postgis
- postgresql12Packages.postgis.doc
- postgresql13Packages.postgis
- postgresql13Packages.postgis.doc
- postgresqlPackages.postgis (postgresql14Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql14Packages.postgis.doc)
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- python310Packages.bsuite
- python310Packages.bsuite.dist
- python310Packages.fiona
- python310Packages.fiona.dist
- python310Packages.folium
- python310Packages.folium.dist
- python310Packages.geopandas
- python310Packages.geopandas.dist
- python310Packages.osmnx
- python310Packages.osmnx.dist
- python310Packages.pc-ble-driver-py
- python310Packages.pc-ble-driver-py.dist
- python310Packages.plotnine
- python310Packages.plotnine.dist
- python310Packages.pygmt
- python310Packages.pygmt.dist
- python310Packages.python-mapnik
- python310Packages.python-mapnik.dist
- python310Packages.rasterio
- python310Packages.rasterio.dist
- python310Packages.vowpalwabbit
- python310Packages.vowpalwabbit.dist
- python310Packages.wktutils
- python310Packages.wktutils.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.gdal
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.vowpalwabbit
- python311Packages.vowpalwabbit.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- spdlog
- spdlog.dev
- spdlog.doc
- sumo
- tiledb
- udig
- vowpal-wabbit
- wasmedge
- waybar
- wsysmon
