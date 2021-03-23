From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.promise: fix tests
Date: Tue, 23 Mar 2021 01:20:28 +0000
Message-ID: <117230.c804512593@nixpkgs.nixlore.dev>
In-Reply-To: <117230@nixpkgs.nixlore.dev>
References: <117230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117230#issuecomment-804512593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117230` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- python38Packages.fastapi: plain log <https://termbin.com/cz3x>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/2a311ab0f2ae22a748469c5b5f5d5a6b/raw/index.html>
- python39Packages.fastapi: log was empty

8 packages built:

- python38Packages.graphene
- python38Packages.graphql-server-core
- python38Packages.promise
- python38Packages.starlette
- python39Packages.graphene
- python39Packages.graphql-server-core
- python39Packages.promise
- python39Packages.starlette
