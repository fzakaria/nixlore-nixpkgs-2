From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdparm: 9.60 -> 9.61
Date: Wed, 28 Apr 2021 15:57:37 +0000
Message-ID: <121044.c828572342@nixpkgs.nixlore.dev>
In-Reply-To: <121044@nixpkgs.nixlore.dev>
References: <121044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121044#issuecomment-828572342
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121044` at 86bd136d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 121044` at 86bd136d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
