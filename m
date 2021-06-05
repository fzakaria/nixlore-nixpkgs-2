From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: 0.16.2.1 -> 0.16.3
Date: Sat, 05 Jun 2021 18:20:50 +0000
Message-ID: <125824.c855277091@nixpkgs.nixlore.dev>
In-Reply-To: <125824@nixpkgs.nixlore.dev>
References: <125824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125824#issuecomment-855277091
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125824` at 8476d408 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pipx <https://gist.github.com/a609995ab639472ee2704a50684bb1a0>
- python39Packages.pipx <https://gist.github.com/0e3030cbc97f80a46c95f293ae6cad6c>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125824` at 8476d408 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pipx <https://gist.github.com/5d2a93d370582cbe31771d0ac615ceac>
- python39Packages.pipx <https://gist.github.com/3ab22eb3002ac44afd7a9288d40fabb4>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
