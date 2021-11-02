From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-astropy: fix build, add missing dep
Date: Tue, 02 Nov 2021 19:25:02 +0000
Message-ID: <144260.c958099486@nixpkgs.nixlore.dev>
In-Reply-To: <144260@nixpkgs.nixlore.dev>
References: <144260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144260#issuecomment-958099486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 144260` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- python38Packages.sunpy: log was empty
- python39Packages.sunpy: log was empty

12 packages built:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.reproject
- python38Packages.spectral-cube
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.reproject
- python39Packages.spectral-cube
