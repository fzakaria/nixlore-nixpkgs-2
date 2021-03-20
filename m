From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-maps: fix
Date: Sat, 20 Mar 2021 18:23:14 +0000
Message-ID: <117045.c803439107@nixpkgs.nixlore.dev>
In-Reply-To: <117045@nixpkgs.nixlore.dev>
References: <117045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117045#issuecomment-803439107
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117045` at ebd9adf9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- pure-maps <https://gist.github.com/fc575e798dc0e292828983c7dd5c6169>
- python38Packages.geomag <https://gist.github.com/6c7ff91fb194923173c27a261a0aae93>
- python39Packages.geomag <https://gist.github.com/e5e9090ce8a0de8f4c88f695cf12e068>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/pure-maps/default.nix:19:5:
```
   |
19 |     ./unvendor.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 117045` at ebd9adf9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- pure-maps <https://gist.github.com/f3057a426a49cd061753d1e816df99bd>
- python38Packages.geomag <https://gist.github.com/8b11cf5ee49659bc21a6b73d306485f9>
- python39Packages.geomag <https://gist.github.com/5a338ccb13f2d7ece388277850688bf5>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/pure-maps/default.nix:19:5:
```
   |
19 |     ./unvendor.patch
   |     ^
```
