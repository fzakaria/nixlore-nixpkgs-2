From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lowdown: 0.8.6 -> 0.9.0; nixUnstable: 2.4pre20210922 -> 2.4pre20211001
Date: Thu, 23 Sep 2021 22:30:39 +0000
Message-ID: <139234.c926210316@nixpkgs.nixlore.dev>
In-Reply-To: <139234@nixpkgs.nixlore.dev>
References: <139234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139234#issuecomment-926210316
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139234` at 5a3ca08c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- hydra-unstable <https://gist.github.com/975af00094a10c1a9c8f93f652eafac7>
- nix-direnv-flakes <https://gist.github.com/641804a58daaa6eeb9aaa6535ec57c74>
- nix-update <https://gist.github.com/9814484068428b72174851862fb544d7>
- nixUnstable <https://gist.github.com/6a0d2b4aa3bd2668c4463281fb7a73eb>
- nixpkgs-review <https://gist.github.com/d90fd634c8a977d00aed09a2da8ccb34>
- rnix-lsp <https://gist.github.com/d15861e7062b485d3043795364fd9d13>

  1 package built successfully:

- lowdown

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139234` at 5a3ca08c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- hydra-unstable <https://gist.github.com/5dcb140789efb9f8ec4a697cc5b42e64>
- nix-direnv-flakes <https://gist.github.com/57ff417fd3e5b192932a9a4336fd52c4>
- nix-update <https://gist.github.com/cd96db0f0196917bca12bbea5fa163b1>
- nixUnstable <https://gist.github.com/fc028f5dd88993a9e6c3b2a002a3d9e0>
- nixpkgs-review <https://gist.github.com/f14e0af6dfff74cbf6788764d123a480>
- rnix-lsp <https://gist.github.com/540dde051deb04791781abbc2d8f8118>

  1 package built successfully:

- lowdown

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
