From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] savepagenow: ini at 1.1.1, topgrade: 6.5.0 -> 6.5.1, pythonPackages.xarray: 0.16.1 -> 0.16.2
Date: Tue, 16 Feb 2021 06:28:00 +0000
Message-ID: <113253.c779616261@nixpkgs.nixlore.dev>
In-Reply-To: <113253@nixpkgs.nixlore.dev>
References: <113253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113253#issuecomment-779616261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113253` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

10 packages marked as broken and skipped:

- cq-editor
- python37Packages.arviz
- python37Packages.pygmt
- python37Packages.pymc3
- python38Packages.arviz
- python38Packages.pygmt
- python38Packages.pymc3
- python39Packages.arviz
- python39Packages.pygmt
- python39Packages.pymc3

  4 packages failed to build and are new build failures:

- python37Packages.spyder-kernels_0_5: log https://termbin.com/2xq8 <https://termbin.com/2xq8>
- python38Packages.spyder-kernels_0_5: log https://termbin.com/xbxi <https://termbin.com/xbxi>
- python39Packages.datashader: log was empty
- python39Packages.spyder-kernels_0_5: log https://termbin.com/8psxn <https://termbin.com/8psxn>

19 packages built:

- python37Packages.datashader
- python37Packages.ipydatawidgets
- python37Packages.osmpythontools
- python37Packages.traittypes
- python37Packages.wrf-python
- python37Packages.xarray
- python38Packages.datashader
- python38Packages.ipydatawidgets
- python38Packages.osmpythontools
- python38Packages.traittypes
- python38Packages.wrf-python
- python38Packages.xarray
- python39Packages.ipydatawidgets
- python39Packages.osmpythontools
- python39Packages.traittypes
- python39Packages.wrf-python
- python39Packages.xarray
- savepagenow
- topgrade
