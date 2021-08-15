From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liberfa: 1.7.1 -> 2.0.0
Date: Sun, 15 Aug 2021 10:29:45 +0000
Message-ID: <133888.c899029292@nixpkgs.nixlore.dev>
In-Reply-To: <133888@nixpkgs.nixlore.dev>
References: <133888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133888#issuecomment-899029292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 133888` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build and already failed to build on hydra master:

- python38Packages.aplpy: log was empty
- python38Packages.asdf: log was empty
- python38Packages.pyregion: log was empty
- python38Packages.pytest-astropy: log was empty
- python38Packages.reproject: log was empty
- python38Packages.spectral-cube: log was empty
- python38Packages.sunpy: log was empty
- python39Packages.aplpy: log was empty
- python39Packages.asdf: log was empty
- python39Packages.pyregion: log was empty
- python39Packages.pytest-astropy: log was empty
- python39Packages.reproject: log was empty
- python39Packages.spectral-cube: log was empty
- python39Packages.sunpy: log was empty

  7 packages failed to build and are new build failures:

- python39Packages.astropy: log was empty
- python39Packages.astropy-healpix: log was empty
- python39Packages.astroquery: log was empty
- python39Packages.drms: log was empty
- python39Packages.pyavm: log was empty
- python39Packages.pytest-astropy-header: log was empty
- python39Packages.radio_beam: log was empty

10 packages built:

- liberfa
- python38Packages.astropy
- python38Packages.astropy-healpix
- python38Packages.astroquery
- python38Packages.drms
- python38Packages.pyavm
- python38Packages.pyerfa
- python38Packages.pytest-astropy-header
- python38Packages.radio_beam
- python39Packages.pyerfa
