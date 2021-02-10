From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: 0.14.0 -> 0.15.0
Date: Wed, 10 Feb 2021 22:19:56 +0000
Message-ID: <112657.c777074410@nixpkgs.nixlore.dev>
In-Reply-To: <112657@nixpkgs.nixlore.dev>
References: <112657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112657#issuecomment-777074410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112657` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- python37Packages.fastapi
- python37Packages.starlette
- python38Packages.fastapi
- python38Packages.starlette
- python39Packages.fastapi
- python39Packages.google-music
- python39Packages.starlette

  16 packages failed to build and are new build failures:

- python37Packages.aioextensions: log https://termbin.com/pzc8 <https://termbin.com/pzc8>
- python37Packages.entrance: log was empty
- python37Packages.entrance-with-router-features: log was empty
- python37Packages.qiskit: log was empty
- python37Packages.sanic: log https://termbin.com/qggc <https://termbin.com/qggc>
- python37Packages.sanic-auth: log was empty
- python38Packages.aioextensions: log https://termbin.com/q2s8 <https://termbin.com/q2s8>
- python38Packages.entrance: log was empty
- python38Packages.entrance-with-router-features: log was empty
- python38Packages.qiskit: log was empty
- python38Packages.sanic: log https://termbin.com/0r4ef <https://termbin.com/0r4ef>
- python38Packages.sanic-auth: log was empty
- python39Packages.entrance: log was empty
- python39Packages.entrance-with-router-features: log was empty
- python39Packages.sanic: log https://termbin.com/qwx2w <https://termbin.com/qwx2w>
- python39Packages.sanic-auth: log was empty

56 packages built:

- aiodnsbrute
- datasette (python38Packages.datasette)
- google-music-scripts
- home-assistant
- mtprotoproxy
- python37Packages.PyRMVtransport
- python37Packages.aiorun
- python37Packages.anyio
- python37Packages.asyncpg
- python37Packages.axis
- python37Packages.databases
- python37Packages.datasette
- python37Packages.google-music
- python37Packages.httpcore
- python37Packages.httpx
- python37Packages.ircrobots
- python37Packages.orm
- python37Packages.pproxy
- python37Packages.qiskit-ibmq-provider
- python37Packages.respx
- python37Packages.uvicorn
- python37Packages.uvloop
- python38Packages.PyRMVtransport
- python38Packages.aiorun
- python38Packages.anyio
- python38Packages.asyncpg
- python38Packages.axis
- python38Packages.databases
- python38Packages.google-music
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.ircrobots
- python38Packages.orm
- python38Packages.pproxy
- python38Packages.qiskit-ibmq-provider
- python38Packages.respx
- python38Packages.uvicorn
- python38Packages.uvloop
- python39Packages.PyRMVtransport
- python39Packages.aioextensions
- python39Packages.aiorun
- python39Packages.anyio
- python39Packages.asyncpg
- python39Packages.axis
- python39Packages.databases
- python39Packages.datasette
- python39Packages.httpcore
- python39Packages.httpx
- python39Packages.ircrobots
- python39Packages.orm
- python39Packages.pproxy
- python39Packages.respx
- python39Packages.uvicorn
- python39Packages.uvloop
- sourcehut.listssrht
- theharvester
