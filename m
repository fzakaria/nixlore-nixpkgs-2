From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: 0.15.0 -> 0.15.1
Date: Tue, 16 Feb 2021 22:57:09 +0000
Message-ID: <113219.c780171539@nixpkgs.nixlore.dev>
In-Reply-To: <113219@nixpkgs.nixlore.dev>
References: <113219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113219#issuecomment-780171539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113219` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- python37Packages.fastapi
- python37Packages.starlette
- python38Packages.fastapi
- python38Packages.starlette
- python39Packages.fastapi
- python39Packages.google-music
- python39Packages.starlette

  8 packages failed to build and are new build failures:

- python37Packages.aioextensions: log https://termbin.com/kys0c <https://termbin.com/kys0c>
- python37Packages.qiskit: log was empty
- python37Packages.slack-sdk: log https://termbin.com/j6x8 <https://termbin.com/j6x8>
- python38Packages.aioextensions: log https://termbin.com/1gu8 <https://termbin.com/1gu8>
- python38Packages.qiskit: log was empty
- python38Packages.slack-sdk: log https://termbin.com/icny1 <https://termbin.com/icny1>
- python39Packages.aioextensions: log https://termbin.com/7pr0 <https://termbin.com/7pr0>
- python39Packages.slack-sdk: log https://termbin.com/sg3v <https://termbin.com/sg3v>

67 packages built:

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
- python37Packages.entrance
- python37Packages.entrance-with-router-features
- python37Packages.google-music
- python37Packages.httpcore
- python37Packages.httpx
- python37Packages.ircrobots
- python37Packages.orm
- python37Packages.pproxy
- python37Packages.qiskit-ibmq-provider
- python37Packages.respx
- python37Packages.sanic
- python37Packages.sanic-auth
- python37Packages.uvicorn
- python37Packages.uvloop
- python38Packages.PyRMVtransport
- python38Packages.aiorun
- python38Packages.anyio
- python38Packages.asyncpg
- python38Packages.axis
- python38Packages.databases
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.google-music
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.ircrobots
- python38Packages.orm
- python38Packages.pproxy
- python38Packages.qiskit-ibmq-provider
- python38Packages.respx
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.uvicorn
- python38Packages.uvloop
- python39Packages.PyRMVtransport
- python39Packages.aiorun
- python39Packages.anyio
- python39Packages.asyncpg
- python39Packages.axis
- python39Packages.databases
- python39Packages.datasette
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.httpcore
- python39Packages.httpx
- python39Packages.ircrobots
- python39Packages.orm
- python39Packages.pproxy
- python39Packages.respx
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.uvicorn
- python39Packages.uvloop
- sourcehut.listssrht
- theharvester

probably darwin sandbox issues
