From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: 1.7.1 -> 1.8.0
Date: Sat, 06 Mar 2021 04:01:51 +0000
Message-ID: <115173.c791862251@nixpkgs.nixlore.dev>
In-Reply-To: <115173@nixpkgs.nixlore.dev>
References: <115173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115173#issuecomment-791862251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115173` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python37Packages.skorch
- python38Packages.skorch

  2 packages failed to build and already failed to build on hydra master:

- python37Packages.shap: log was empty
- python38Packages.shap: log was empty

15 packages built:

- python37Packages.ignite
- python37Packages.pywick
- python37Packages.rising
- python37Packages.slicer
- python37Packages.tensorboardx
- python37Packages.test-tube
- python38Packages.ignite
- python38Packages.pywick
- python38Packages.rising
- python38Packages.slicer
- python38Packages.tensorboardx
- python38Packages.test-tube
- python39Packages.slicer
- python39Packages.tensorboardx
- python39Packages.test-tube
