From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] backblaze-b2: 2.1.0 -> 2.4.0
Date: Sat, 01 May 2021 09:32:51 +0000
Message-ID: <121374.c830595748@nixpkgs.nixlore.dev>
In-Reply-To: <121374@nixpkgs.nixlore.dev>
References: <121374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121374#issuecomment-830595748
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121374` at 6a85c1d2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- backblaze-b2
- deja-dup
- duplicity
- duply
- python38Packages.b2sdk
- python38Packages.rst2ansi
- python39Packages.b2sdk
- python39Packages.rst2ansi

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/b2sdk/default.nix:61:3:
```
   |
61 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 121374` at 6a85c1d2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- backblaze-b2
- deja-dup
- duplicity
- duply
- python38Packages.b2sdk
- python38Packages.rst2ansi
- python39Packages.b2sdk
- python39Packages.rst2ansi

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/b2sdk/default.nix:61:3:
```
   |
61 |   meta = with lib; {
   |   ^
```
