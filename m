From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scons: use python2 for all scons versions <4
Date: Tue, 17 Aug 2021 16:33:45 +0000
Message-ID: <134322.c900449892@nixpkgs.nixlore.dev>
In-Reply-To: <134322@nixpkgs.nixlore.dev>
References: <134322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134322#issuecomment-900449892
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134322` at f6802481 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- globulation2

  1 package failed to build:

- nova-filters <https://gist.github.com/41e68653ac190ffd4a87c35d07ecae46>

  6 packages built successfully:

- btanks
- conky
- gtklick
- klick
- toluapp
- wargus

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134322` at f6802481 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- btanks
- conky
- globulation2
- gtklick
- klick
- nova-filters
- toluapp
- wargus
