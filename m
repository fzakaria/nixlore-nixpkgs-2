From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lammps: stable_22Aug2018 -> stable_29Oct2020
Date: Sat, 23 Jan 2021 19:39:36 +0000
Message-ID: <110590.c766167668@nixpkgs.nixlore.dev>
In-Reply-To: <110590@nixpkgs.nixlore.dev>
References: <110590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110590#issuecomment-766167668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110590` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- python37Packages.dftfit: log was empty
- python37Packages.lammps-cython: log https://termbin.com/lehf <https://termbin.com/lehf>
- python38Packages.dftfit: log was empty
- python38Packages.lammps-cython: log https://termbin.com/f3q2 <https://termbin.com/f3q2>

2 packages built:

- lammps
- lammps-mpi
