From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fiona: add certifi
Date: Sun, 04 Apr 2021 20:08:47 +0000
Message-ID: <118494.c813092459@nixpkgs.nixlore.dev>
In-Reply-To: <118494@nixpkgs.nixlore.dev>
References: <118494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118494#issuecomment-813092459
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118494` at 7ad342bc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.cartopy
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.cartopy
- python39Packages.geopandas
- python39Packages.osmnx

  2 packages failed to build:

- python38Packages.fiona <https://gist.github.com/0ed79271b8738ff79f998a6e3373cb4c>
- python39Packages.fiona <https://gist.github.com/f6dd69ecea80c904e9d1ce25ce135ed2>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118494` at 7ad342bc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.cartopy
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.cartopy
- python39Packages.geopandas
- python39Packages.osmnx

  2 packages built successfully:

- python38Packages.fiona
- python39Packages.fiona
