From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: 3.0.1 -> 4.1.0, pythonPackages.docopt-ng: init at 0.7.2
Date: Sat, 21 Aug 2021 19:19:09 +0000
Message-ID: <133635.c903164103@nixpkgs.nixlore.dev>
In-Reply-To: <133635@nixpkgs.nixlore.dev>
References: <133635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133635#issuecomment-903164103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 133635` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package failed to build and are new build failure:

- nixos-install-tools: log was empty

4 packages built:

- python38Packages.docopt-ng
- python38Packages.staticjinja
- python39Packages.docopt-ng
- staticjinja (python39Packages.staticjinja)
