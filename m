From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic: 2.9.6 -> 2.9.7
Date: Wed, 28 Apr 2021 12:56:47 +0000
Message-ID: <121018.c828432907@nixpkgs.nixlore.dev>
In-Reply-To: <121018@nixpkgs.nixlore.dev>
References: <121018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121018#issuecomment-828432907
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121018` at 28ada017 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gmic

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/graphics/gmic/default.nix:50:3:
```
   |
50 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 121018` at 28ada017 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gmic
