From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colorlog: 4.8.0 -> 5.0.1
Date: Tue, 13 Apr 2021 16:59:00 +0000
Message-ID: <119344.c818893654@nixpkgs.nixlore.dev>
In-Reply-To: <119344@nixpkgs.nixlore.dev>
References: <119344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119344#issuecomment-818893654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119344` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python38Packages.optuna
- python39Packages.optuna

  3 packages failed to build and already failed to build on hydra master:

- apache-airflow: plain log <https://termbin.com/q8op>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/32a0980f96bd6f6f4535413b9e382dd6/raw/index.html>
- cot: log was empty
- python39Packages.cot: log was empty

  1 package failed to build and are new build failure:

- (python38Packages.cot): log was empty

19 packages built:

- errbot
- esphome
- python38Packages.abodepy
- python38Packages.clldutils
- python38Packages.colorlog
- python38Packages.dask-gateway-server
- python38Packages.phonemizer
- python38Packages.pyenvisalink
- python38Packages.segments
- python38Packages.skybellpy
- python39Packages.abodepy
- python39Packages.clldutils
- python39Packages.colorlog
- python39Packages.dask-gateway-server
- python39Packages.phonemizer
- python39Packages.pyenvisalink
- python39Packages.segments
- python39Packages.skybellpy
- rapid-photo-downloader
