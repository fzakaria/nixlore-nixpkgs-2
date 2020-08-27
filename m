From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: editorconfig fixes
Date: Thu, 27 Aug 2020 19:50:56 +0000
Message-ID: <96438.r477032365@nixpkgs.nixlore.dev>
In-Reply-To: <96438@nixpkgs.nixlore.dev>
References: <96438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96438#pullrequestreview-477032365
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/96438
2 packages failed to build:
python37Packages.sumo python38Packages.sumo

16 packages built:
python27Packages.palettable python27Packages.rhpl python37Packages.dftfit python37Packages.lammps-cython python37Packages.nassl python37Packages.palettable python37Packages.pymatgen python37Packages.pymatgen-lammps python37Packages.sslyze python38Packages.dftfit python38Packages.lammps-cython python38Packages.nassl python38Packages.palettable python38Packages.pymatgen python38Packages.pymatgen-lammps sslyze
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
