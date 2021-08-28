From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdparm: 1.11 -> 1.12
Date: Sat, 28 Aug 2021 04:52:13 +0000
Message-ID: <135995.c907569646@nixpkgs.nixlore.dev>
In-Reply-To: <135995@nixpkgs.nixlore.dev>
References: <135995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135995#issuecomment-907569646
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135995` at d0b62a54 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sdparm

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/sdparm/default.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 135995` at d0b62a54 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sdparm

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/sdparm/default.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
