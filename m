From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.ghc8102Binary: fix extra inputs, fix ofborg eval
Date: Fri, 25 Sep 2020 22:22:41 +0000
Message-ID: <98808.c699185567@nixpkgs.nixlore.dev>
In-Reply-To: <98808@nixpkgs.nixlore.dev>
References: <98808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98808#issuecomment-699185567
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-98808/nixpkgs -qaP --xml --out-path --show-trace --meta
Nothing to be built.
https://github.com/NixOS/nixpkgs/pull/98808
$ nix-shell /home/jon/.cache/nixpkgs-review/pr-98808/shell.nix
```
