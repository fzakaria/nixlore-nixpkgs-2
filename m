From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minetest: 5.3.0 -> 5.4.1
Date: Mon, 26 Apr 2021 10:55:59 +0000
Message-ID: <120713.c826737137@nixpkgs.nixlore.dev>
In-Reply-To: <120713@nixpkgs.nixlore.dev>
References: <120713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120713#issuecomment-826737137
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120713` at 602e95fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- minetest <https://gist.github.com/e6c3ca7de8a933f8b3d45009237621f9> (minetestclient_5)

  1 package built successfully:

- minetestserver_5

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120713` at 602e95fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- minetest (minetestclient_5)
- minetestserver_5
