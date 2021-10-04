From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pjsip: 2.10 -> 2.11.1
Date: Mon, 04 Oct 2021 06:06:19 +0000
Message-ID: <140436.c933169831@nixpkgs.nixlore.dev>
In-Reply-To: <140436@nixpkgs.nixlore.dev>
References: <140436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140436#issuecomment-933169831
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140436` at 562f4383 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ring-daemon

  2 packages failed to build:

- mumsi <https://gist.github.com/151fb47562dfc852fdcf2ec915242a8c>
- pjsip <https://gist.github.com/79e424f4f7be549d0b1c66f5f69ce5fe>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 140436` at 562f4383 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ring-daemon

  2 packages failed to build:

- mumsi <https://gist.github.com/9c0e1aa898d2634dd7912c2c77458213>
- pjsip <https://gist.github.com/d85b92bfe7e13c2f429773b6351edf87>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
