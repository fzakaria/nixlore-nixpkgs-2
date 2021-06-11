From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angrcli: init at 1.1.1
Date: Fri, 11 Jun 2021 01:54:36 +0000
Message-ID: <126515.c859203150@nixpkgs.nixlore.dev>
In-Reply-To: <126515@nixpkgs.nixlore.dev>
References: <126515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126515#issuecomment-859203150
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126515` at fbf7ca73 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.angrcli <https://gist.github.com/c47ad975282af7e777b573cfd44ef611>
- python39Packages.angrcli <https://gist.github.com/e5b33fcfe8cf3cd7ad36f61a70289186>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126515` at fbf7ca73 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.angrcli
- python39Packages.angrcli
