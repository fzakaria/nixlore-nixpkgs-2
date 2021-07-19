From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.uncertainties: 3.1.5 -> 3.1.6
Date: Mon, 19 Jul 2021 23:08:14 +0000
Message-ID: <130655.r710047741@nixpkgs.nixlore.dev>
In-Reply-To: <130655@nixpkgs.nixlore.dev>
References: <130655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130655#pullrequestreview-710047741
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/130655

2 packages marked as broken and skipped:
python38Packages.pymatgen-lammps python39Packages.pymatgen-lammps

2 packages failed to build:
python38Packages.sumo python39Packages.sumo

14 packages built:
datasette python38Packages.castepxbin python38Packages.pint python38Packages.pymatgen python38Packages.qcelemental python38Packages.qcengine python38Packages.uncertainties python39Packages.castepxbin python39Packages.datasette python39Packages.pint python39Packages.pymatgen python39Packages.qcelemental python39Packages.qcengine python39Packages.uncertainties
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
