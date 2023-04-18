From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 1.7 -> 1.8
Date: Tue, 18 Apr 2023 18:40:42 +0000
Message-ID: <226371.c1513634100@nixpkgs.nixlore.dev>
In-Reply-To: <226371@nixpkgs.nixlore.dev>
References: <226371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226371#issuecomment-1513634100
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 226371` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- ameba
- amqpcat
- crystal2nix
- crystal_1_2
- crystal_1_2.bin
- crystal_1_2.lib
- crystal_1_7
- crystal_1_7.bin
- crystal_1_7.lib
- kakoune-cr
- oq
- scry
- thicket

  7 packages built:

- crystal (crystal_1_8)
- crystal.bin (crystal_1_8.bin)
- crystal.lib (crystal_1_8.lib)
- icr
- invidious
- lucky-cli
- shards (shards_0_17)
