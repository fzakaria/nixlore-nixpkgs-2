From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.adblock: 0.4.0 -> 0.4.4
Date: Sun, 06 Jun 2021 18:04:55 +0000
Message-ID: <125968.c855438194@nixpkgs.nixlore.dev>
In-Reply-To: <125968@nixpkgs.nixlore.dev>
References: <125968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125968#issuecomment-855438194
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125968` at a9fe6224 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.adblock
- python39Packages.adblock
- qutebrowser

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/adblock/default.nix:15:3:
```
   |
15 | , python
   |   ^
```
--------

Result of `nixpkgs-review pr 125968` at a9fe6224 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.adblock
- python39Packages.adblock
- qutebrowser

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/adblock/default.nix:15:3:
```
   |
15 | , python
   |   ^
```
