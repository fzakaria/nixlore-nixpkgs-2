From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: fix darwin builds
Date: Wed, 13 Jan 2021 07:46:06 +0000
Message-ID: <109137.c759269089@nixpkgs.nixlore.dev>
In-Reply-To: <109137@nixpkgs.nixlore.dev>
References: <109137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109137#issuecomment-759269089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109137` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages failed to build and are new build failures:

- ameba: log was empty
- crystal: log was empty
- (crystal_0_35): log was empty
- crystal2nix: log was empty
- crystal_0_31: log https://termbin.com/sn0f7 <https://termbin.com/sn0f7>
- crystal_0_32: log was empty
- crystal_0_33: log was empty
- crystal_0_34: log was empty
- gitAndTools.thicket: log was empty
- icr: log was empty
- lucky-cli: log was empty
- mint: log was empty
- oq: log was empty
- scry: log was empty
- shards: log was empty
- (shards_0_12): log was empty
- shards_0_11: log was empty
