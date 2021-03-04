From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eiskaltdcpp: 2.4.1 -> 2.4.2
Date: Thu, 04 Mar 2021 15:15:02 +0000
Message-ID: <115091.c790690985@nixpkgs.nixlore.dev>
In-Reply-To: <115091@nixpkgs.nixlore.dev>
References: <115091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115091#issuecomment-790690985
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115091` at 81229274 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- eiskaltdcpp <https://gist.github.com/f3cc7244ed3573a2509c2d1e634a2c95>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/p2p/eiskaltdcpp/default.nix:44:3:
```
   |
44 |   meta = with lib; {
   |   ^
```
