From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaraco-net: fix test on darwin
Date: Sun, 21 May 2023 07:51:11 +0000
Message-ID: <233169.c1556110425@nixpkgs.nixlore.dev>
In-Reply-To: <233169@nixpkgs.nixlore.dev>
References: <233169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233169#issuecomment-1556110425
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233169` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.jaraco-abode
- python310Packages.jaraco-abode.dist

  2 packages built:

- python310Packages.jaraco-net
- python310Packages.jaraco-net.dist
