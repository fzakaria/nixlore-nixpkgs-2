From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 6.0.6 -> 6.0.10
Date: Fri, 22 Jan 2021 16:32:09 +0000
Message-ID: <110434.c765532826@nixpkgs.nixlore.dev>
In-Reply-To: <110434@nixpkgs.nixlore.dev>
References: <110434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110434#issuecomment-765532826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110434` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- python38Packages.python-redis-lock: log https://termbin.com/jfw3u <https://termbin.com/jfw3u>
- python39Packages.python-redis-lock: log https://termbin.com/qxl8 <https://termbin.com/qxl8>

5 packages built:

- python37Packages.pyres
- python37Packages.python-redis-lock
- python38Packages.pyres
- python39Packages.pyres
- redis
