From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [staging-next] python3Packages:*, fixes
Date: Mon, 19 Apr 2021 02:30:20 +0000
Message-ID: <119819.c822125244@nixpkgs.nixlore.dev>
In-Reply-To: <119819@nixpkgs.nixlore.dev>
References: <119819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119819#issuecomment-822125244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119819` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python38Packages.textacy
- python39Packages.textacy

  1 package failed to build and already failed to build on hydra master:

- python38Packages.dask-ml: log was empty

  2 packages failed to build and are new build failures:

- python38Packages.spacy: log was empty
- python39Packages.spacy: log was empty

16 packages built:

- check-esxi-hardware
- lutris
- lutris-free
- lutris-unwrapped
- python38Packages.dask-glm
- python38Packages.pywbem
- python38Packages.thinc
- python38Packages.uncompyle6
- unrpa (python38Packages.unrpa)
- python38Packages.xdis
- python38Packages.yamlloader
- python39Packages.dask-glm
- python39Packages.pywbem
- python39Packages.thinc
- python39Packages.xdis
- python39Packages.yamlloader
