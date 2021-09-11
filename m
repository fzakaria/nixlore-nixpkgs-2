From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.progressbar2: 3.53.1 -> 3.53.2
Date: Sat, 11 Sep 2021 16:21:12 +0000
Message-ID: <137283.c917433256@nixpkgs.nixlore.dev>
In-Reply-To: <137283@nixpkgs.nixlore.dev>
References: <137283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137283#issuecomment-917433256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 137283` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and already failed to build on hydra master:

- portmod: log was empty
- python38Packages.baselines: log was empty
- python38Packages.gradient: log was empty
- python39Packages.baselines: log was empty
- python39Packages.gradient: log was empty

7 packages built:

- python38Packages.angr
- python38Packages.angrop
- python38Packages.progressbar2
- python39Packages.angr
- python39Packages.angrop
- python39Packages.progressbar2
- truvari
