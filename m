From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: 1.5.3 -> 1.7.2
Date: Fri, 04 Jun 2021 04:20:13 +0000
Message-ID: <125609.c854346697@nixpkgs.nixlore.dev>
In-Reply-To: <125609@nixpkgs.nixlore.dev>
References: <125609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125609#issuecomment-854346697
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125609` at 9eab1eca run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- brise <https://gist.github.com/6d689dd6440ae1d403571228299ab0c0>
- fcitx-engines.rime <https://gist.github.com/c57f7878ab38f856c5ac6e2c18ac51e5>
- fcitx5-rime <https://gist.github.com/f01cff9209f356e4a53528243df45bb6>
- ibus-engines.rime <https://gist.github.com/776647eb51e60c6c871c23843e3991f2>
- librime <https://gist.github.com/0e0ccaa2dbbb2399af86fb7ad700817e>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125609` at 9eab1eca run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- brise <https://gist.github.com/aae38d12d7810ca8ca1be9354d795c2f>
- fcitx-engines.rime <https://gist.github.com/a3e5fbca29b172846b5c8da9432df2d9>
- fcitx5-rime <https://gist.github.com/2d3ad1fb6bd3b9058e237b7e9213453c>
- ibus-engines.rime <https://gist.github.com/5aa53b0e74f39a1aac569e6f3c0d51f6>
- librime <https://gist.github.com/6d1a58483c57d8e528e3cfae77d110e1>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
