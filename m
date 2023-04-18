From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: migrate to pcre2 on 1.8
Date: Tue, 18 Apr 2023 22:45:14 +0000
Message-ID: <226932.c1513877210@nixpkgs.nixlore.dev>
In-Reply-To: <226932@nixpkgs.nixlore.dev>
References: <226932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226932#issuecomment-1513877210
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 226932` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- crystal_1_2
- crystal_1_2.bin
- crystal_1_2.lib
- crystal_1_7
- crystal_1_7.bin
- crystal_1_7.lib
- kakoune-cr
- scry

  12 packages built:

- ameba
- amqpcat
- crystal (crystal_1_8)
- crystal.bin (crystal_1_8.bin)
- crystal.lib (crystal_1_8.lib)
- crystal2nix
- icr
- invidious
- lucky-cli
- oq
- shards (shards_0_17)
- thicket
