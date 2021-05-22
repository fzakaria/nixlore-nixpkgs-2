From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdparm: 9.61 -> 9.62
Date: Sat, 22 May 2021 19:24:30 +0000
Message-ID: <124059.c846452798@nixpkgs.nixlore.dev>
In-Reply-To: <124059@nixpkgs.nixlore.dev>
References: <124059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124059#issuecomment-846452798
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124059` at 1caa40b3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- gparted
- hdparm
- tlp

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/hdparm/default.nix:21:5:
```
   |
21 |     maintainers = [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 124059` at 1caa40b3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- gparted
- hdparm
- tlp

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/hdparm/default.nix:21:5:
```
   |
21 |     maintainers = [ ];
   |     ^
```
