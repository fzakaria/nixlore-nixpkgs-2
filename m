From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic: 1.8 -> 1.8.1
Date: Sat, 17 Apr 2021 17:39:59 +0000
Message-ID: <119477.c821859386@nixpkgs.nixlore.dev>
In-Reply-To: <119477@nixpkgs.nixlore.dev>
References: <119477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119477#issuecomment-821859386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119477` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- python38Packages.fastapi: log was empty
- python39Packages.fastapi: log was empty

5 packages built:

- jellyfin-mpv-shim
- python38Packages.hypothesis-auto
- python38Packages.pydantic
- python39Packages.hypothesis-auto
- python39Packages.pydantic
