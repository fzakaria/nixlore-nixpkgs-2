From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Emacs packages updates
Date: Thu, 13 May 2021 06:30:07 +0000
Message-ID: <122797.c840342547@nixpkgs.nixlore.dev>
In-Reply-To: <122797@nixpkgs.nixlore.dev>
References: <122797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122797#issuecomment-840342547
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122797` at 8a697181 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- auctex

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/typesetting/tex/auctex/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 122797` at 8a697181 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- auctex
