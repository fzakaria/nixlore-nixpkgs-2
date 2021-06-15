From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.elgato: init at 2.1.1
Date: Tue, 15 Jun 2021 10:12:02 +0000
Message-ID: <126918.c861373373@nixpkgs.nixlore.dev>
In-Reply-To: <126918@nixpkgs.nixlore.dev>
References: <126918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126918#issuecomment-861373373
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126918` at fea7825e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.elgato
- python39Packages.elgato

  1 suggestion:

- warning: unused-argument

Unused argument: `packaging`.
Near pkgs/development/python-modules/elgato/default.nix:7:3:
```
  |
7 | , packaging
  |   ^
```
--------

Result of `nixpkgs-review pr 126918` at fea7825e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.elgato
- python39Packages.elgato

  1 suggestion:

- warning: unused-argument

Unused argument: `packaging`.
Near pkgs/development/python-modules/elgato/default.nix:7:3:
```
  |
7 | , packaging
  |   ^
```
