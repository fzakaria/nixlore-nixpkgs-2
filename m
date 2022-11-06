From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/sources: remove 2 usages of toString on a path which will be read using fileContents
Date: Sun, 06 Nov 2022 18:45:39 +0000
Message-ID: <199812.c1304867184@nixpkgs.nixlore.dev>
In-Reply-To: <199812@nixpkgs.nixlore.dev>
References: <199812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199812#issuecomment-1304867184
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting the following in `nix flake check` / `nix build -f ./pkgs/top-level/release.nix tarball`
> ... 
> remember to use [NixOS/nix#6530](https://github.com/NixOS/nix/pull/6530)

those commands work on master
