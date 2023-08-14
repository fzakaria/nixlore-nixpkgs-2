From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dm-haiku: fix build
Date: Mon, 14 Aug 2023 15:03:35 +0000
Message-ID: <249140.c1677507420@nixpkgs.nixlore.dev>
In-Reply-To: <249140@nixpkgs.nixlore.dev>
References: <249140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249140#issuecomment-1677507420
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 249140` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- python310Packages.distrax
- python310Packages.distrax.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.treex
- python311Packages.treex.dist

  7 packages failed to build:

- python310Packages.elegy
- python310Packages.elegy.dist
- python310Packages.treex
- python310Packages.treex.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.dm-haiku.testsout

  3 packages built:

- python310Packages.dm-haiku
- python310Packages.dm-haiku.dist
- python310Packages.dm-haiku.testsout
