From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcs: init at unstable-2021-04-07
Date: Tue, 20 Apr 2021 23:39:04 +0000
Message-ID: <120007.c823669207@nixpkgs.nixlore.dev>
In-Reply-To: <120007@nixpkgs.nixlore.dev>
References: <120007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120007#issuecomment-823669207
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120007` at abe917d0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- dcs
- perl530Packages.CSSMinifier
- perl532Packages.CSSMinifier

--------

Result of `nixpkgs-review pr 120007` at abe917d0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dcs <https://gist.github.com/55c8a5676f83aaa188caef1d0dcec775>

  2 packages built successfully:

- perl530Packages.CSSMinifier
- perl532Packages.CSSMinifier

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
