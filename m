From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: 1.20.1 -> 1.20.2
Date: Wed, 07 Apr 2021 03:16:47 +0000
Message-ID: <118704.c814570009@nixpkgs.nixlore.dev>
In-Reply-To: <118704@nixpkgs.nixlore.dev>
References: <118704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118704#issuecomment-814570009
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118704` at d39a1bfe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  116 packages marked as broken and skipped:

- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- gnome3.gnome-documents
- grass
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- ...

  2 packages failed to build:

- python38Packages.pytest-doctestplus <https://gist.github.com/f086c6596cccb4c4f91ce618b3031bf5>
- python38Packages.pytest-filter-subpackage <https://gist.github.com/c97a181647b0e85fee979d20b0e17cf0>

  2256 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- actdiag (python38Packages.actdiag)
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- almonds
- ...

  42 packages built successfully:

- blockdiag (python38Packages.blockdiag)
- python38Packages.Rtree
- python38Packages.aafigure
- python38Packages.arrayqueues
- python38Packages.asciimatics
- python38Packages.bokeh
- python38Packages.boto
- python38Packages.bottleneck
- python38Packages.clint
- python38Packages.colorspacious
- python38Packages.emcee
- python38Packages.fabulous
- python38Packages.fsspec
- python38Packages.genpy
- python38Packages.geoalchemy2
- python38Packages.haversine
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.imagecodecs-lite
- python38Packages.javaobj-py3
- python38Packages.nose-randomly
- python38Packages.nose_progressive
- python38Packages.numexpr
- python38Packages.numpy
- python38Packages.oauth2client
- python38Packages.pilkit
- python38Packages.pillow
- python38Packages.pyerfa
- python38Packages.pymbolic
- python38Packages.pyrr
- python38Packages.pytest-arraydiff
- python38Packages.pytest-randomly
- python38Packages.pytools
- python38Packages.qrcode
- python38Packages.reportlab
- python38Packages.shapely
- python38Packages.snuggs
- python38Packages.sounddevice
- python38Packages.tables
- python38Packages.tifffile
- python38Packages.traits
- python38Packages.uncertainties

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
