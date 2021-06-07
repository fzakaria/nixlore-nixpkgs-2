From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.garminconnect-aio: init at 0.1.4
Date: Mon, 07 Jun 2021 13:45:00 +0000
Message-ID: <126067.c855942843@nixpkgs.nixlore.dev>
In-Reply-To: <126067@nixpkgs.nixlore.dev>
References: <126067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126067#issuecomment-855942843
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126067` at 123ccb9e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.garminconnect-aio
- python39Packages.garminconnect-aio

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/garminconnect-aio/default.nix:31:3:
```
   |
31 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 126067` at 123ccb9e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.garminconnect-aio
- python39Packages.garminconnect-aio

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/garminconnect-aio/default.nix:31:3:
```
   |
31 |   meta = with lib; {
   |   ^
```
