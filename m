From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: 2021.1.4 -> 2021.1.5 (and more)
Date: Sun, 24 Jan 2021 11:01:38 +0000
Message-ID: <110653.c766328497@nixpkgs.nixlore.dev>
In-Reply-To: <110653@nixpkgs.nixlore.dev>
References: <110653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110653#issuecomment-766328497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110653` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- python39Packages.pyatmo
- python39Packages.pybotvac
- python39Packages.starlette

  2 packages failed to build and are new build failures:

- python37Packages.fastapi: log https://termbin.com/svje <https://termbin.com/svje>
- python38Packages.fastapi: log https://termbin.com/lgxx <https://termbin.com/lgxx>

12 packages built:

- datasette (python38Packages.datasette)
- home-assistant
- python37Packages.asgi-csrf
- python37Packages.datasette
- python37Packages.pyatmo
- python37Packages.pybotvac
- python37Packages.starlette
- python38Packages.asgi-csrf
- python38Packages.pyatmo
- python38Packages.pybotvac
- python38Packages.starlette
- python39Packages.asgi-csrf
