From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-icons: 2017-03-16 -> 2021-02-24
Date: Wed, 24 Feb 2021 21:43:34 +0000
Message-ID: <114276.c785404646@nixpkgs.nixlore.dev>
In-Reply-To: <114276@nixpkgs.nixlore.dev>
References: <114276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114276#issuecomment-785404646
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114276` at 8a89af81 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nixos-icons <https://gist.github.com/021dd538e14abd0e68ce001875f003ff>

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/data/misc/nixos-artwork/icons.nix:21:3:
```
   |
21 |   makeFlags = [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/misc/nixos-artwork/icons.nix:21:3:
```
   |
21 |   makeFlags = [
   |   ^
```
