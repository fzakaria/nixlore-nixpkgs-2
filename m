From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: fix darwin builds
Date: Fri, 15 Jan 2021 15:38:35 +0000
Message-ID: <109137.c761014342@nixpkgs.nixlore.dev>
In-Reply-To: <109137@nixpkgs.nixlore.dev>
References: <109137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109137#issuecomment-761014342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109137` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- icr: log https://termbin.com/0iz8 <https://termbin.com/0iz8>
- mint: log https://termbin.com/i7qa <https://termbin.com/i7qa>
- oq: log https://termbin.com/2g0z <https://termbin.com/2g0z>
- scry: log https://termbin.com/byyi <https://termbin.com/byyi>

11 packages built:

- ameba
- crystal (crystal_0_35)
- crystal2nix
- crystal_0_31
- crystal_0_32
- crystal_0_33
- crystal_0_34
- lucky-cli
- shards (shards_0_12)
- shards_0_11
- thicket
