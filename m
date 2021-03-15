From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 19.07.1 -> 21.03
Date: Mon, 15 Mar 2021 10:29:12 +0000
Message-ID: <116395.c799306486@nixpkgs.nixlore.dev>
In-Reply-To: <116395@nixpkgs.nixlore.dev>
References: <116395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116395#issuecomment-799306486
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116395` at a27bc621 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- leocad <https://gist.github.com/128af1be1ff74c62303d0ef75e9838d5>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/leocad/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 116395` at a27bc621 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- leocad <https://gist.github.com/e18316d5d703a2321f52a64084cbc15f>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/leocad/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
