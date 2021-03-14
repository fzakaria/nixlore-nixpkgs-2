From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyatv: 0.7.6 -> 0.7.7
Date: Sun, 14 Mar 2021 01:20:18 +0000
Message-ID: <116267.c798812920@nixpkgs.nixlore.dev>
In-Reply-To: <116267@nixpkgs.nixlore.dev>
References: <116267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116267#issuecomment-798812920
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116267` at 6a9ad9f7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyatv <https://gist.github.com/35682e32094edc36c84eceb57076bcbb>
- python39Packages.pyatv <https://gist.github.com/bce7ac7dd0adba365f49b78f11e593d0>

  1 suggestion:

- warning: unused-argument

Unused argument: `asynctest`.
Near pkgs/development/python-modules/pyatv/default.nix:4:3:
```
  |
4 | , asynctest
  |   ^
```
--------

Result of `nixpkgs-review pr 116267` at 6a9ad9f7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyatv <https://gist.github.com/5f31dc40c3762d4ea337db1489c93d9e>
- python39Packages.pyatv <https://gist.github.com/f62242caa4c0c665a5eeab171ba215a9>

  1 suggestion:

- warning: unused-argument

Unused argument: `asynctest`.
Near pkgs/development/python-modules/pyatv/default.nix:4:3:
```
  |
4 | , asynctest
  |   ^
```
