From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.flexmock: 0.10.4 -> 0.10.5
Date: Fri, 27 Aug 2021 00:40:35 +0000
Message-ID: <133820.c906836247@nixpkgs.nixlore.dev>
In-Reply-To: <133820@nixpkgs.nixlore.dev>
References: <133820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133820#issuecomment-906836247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 133820` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and already failed to build on hydra master:

- python38Packages.ihatemoney: log was empty
- python38Packages.sqlalchemy-continuum: log was empty
- python39Packages.ihatemoney: log was empty
- python39Packages.sqlalchemy-continuum: log was empty

3 packages built:

- borgmatic
- python38Packages.flexmock
- python39Packages.flexmock
