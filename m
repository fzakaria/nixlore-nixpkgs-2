From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shapely: fix build on darwin
Date: Tue, 29 Dec 2020 14:38:21 +0000
Message-ID: <107859.c752100462@nixpkgs.nixlore.dev>
In-Reply-To: <107859@nixpkgs.nixlore.dev>
References: <107859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107859#issuecomment-752100462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107859` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- flatcam
- python37Packages.mask-rcnn
- python38Packages.mask-rcnn

  19 packages failed to build:

- apache-airflow (python37Packages.apache-airflow)
- python37Packages.aplpy
- python37Packages.cartopy
- python37Packages.geopandas
- python37Packages.labelbox
- python37Packages.osmnx
- python37Packages.pyosmium
- python37Packages.spectral-cube
- python38Packages.aplpy
- python38Packages.cartopy
- python38Packages.geopandas
- python38Packages.labelbox
- python38Packages.osmnx
- python38Packages.pyosmium
- python38Packages.spectral-cube
- python39Packages.basemap
- python39Packages.cartopy
- python39Packages.labelbox
- python39Packages.pyosmium

  21 packages built:

- mapproxy
- python37Packages.basemap
- python37Packages.descartes
- python37Packages.flask-admin
- python37Packages.geoalchemy2
- python37Packages.owslib
- python37Packages.pyproj
- python37Packages.shapely
- python38Packages.basemap
- python38Packages.descartes
- python38Packages.flask-admin
- python38Packages.geoalchemy2
- python38Packages.owslib
- python38Packages.pyproj
- python38Packages.shapely
- python39Packages.descartes
- python39Packages.flask-admin
- python39Packages.geoalchemy2
- python39Packages.owslib
- python39Packages.pyproj
- python39Packages.shapely
