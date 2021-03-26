From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.jupyter-repo2docker: 2021.1.0 -> 2021.3.0
Date: Fri, 26 Mar 2021 17:55:21 +0000
Message-ID: <117710.c808411519@nixpkgs.nixlore.dev>
In-Reply-To: <117710@nixpkgs.nixlore.dev>
References: <117710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117710#issuecomment-808411519
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117710` at db22d0a1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

  1 suggestion:

- warning: unused-argument

Unused argument: `pyyaml`.
Near pkgs/development/python-modules/jupyter-repo2docker/default.nix:7:3:
```
  |
7 | , pyyaml
  |   ^
```
--------

Result of `nixpkgs-review pr 117710` at db22d0a1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

  1 suggestion:

- warning: unused-argument

Unused argument: `pyyaml`.
Near pkgs/development/python-modules/jupyter-repo2docker/default.nix:7:3:
```
  |
7 | , pyyaml
  |   ^
```
