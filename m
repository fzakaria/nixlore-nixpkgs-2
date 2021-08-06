From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdfview: 3.1.2 -> 3.1.3
Date: Fri, 06 Aug 2021 22:32:18 +0000
Message-ID: <132939.c894549836@nixpkgs.nixlore.dev>
In-Reply-To: <132939@nixpkgs.nixlore.dev>
References: <132939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132939#issuecomment-894549836
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132939` at af82f262 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hdfview

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/hdfview/default.nix:52:3:
```
   |
52 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 132939` at af82f262 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hdfview
