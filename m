From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 4.8.3 -> 4.8.4
Date: Tue, 04 May 2021 16:50:16 +0000
Message-ID: <121709.c832089622@nixpkgs.nixlore.dev>
In-Reply-To: <121709@nixpkgs.nixlore.dev>
References: <121709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121709#issuecomment-832089622
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121709` at 69746874 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- gmsh
- octavePackages.bim
- octavePackages.msh
- python38Packages.fipy
- python39Packages.fipy

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/science/math/gmsh/default.nix:23:3:
```
   |
23 |   meta = {
   |   ^
```
