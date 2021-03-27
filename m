From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcsfuse: 0.33.2 -> 0.34.0
Date: Sat, 27 Mar 2021 11:33:24 +0000
Message-ID: <117771.c808718269@nixpkgs.nixlore.dev>
In-Reply-To: <117771@nixpkgs.nixlore.dev>
References: <117771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117771#issuecomment-808718269
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117771` at a434795a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gcsfuse

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/gcsfuse/default.nix:30:5:
```
   |
30 |     maintainers = [];
   |     ^
```
--------

Result of `nixpkgs-review pr 117771` at a434795a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gcsfuse

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/gcsfuse/default.nix:30:5:
```
   |
30 |     maintainers = [];
   |     ^
```
