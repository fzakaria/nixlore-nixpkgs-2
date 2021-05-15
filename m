From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcl: init at 0.6.1
Date: Sat, 15 May 2021 04:51:01 +0000
Message-ID: <123060.c841600142@nixpkgs.nixlore.dev>
In-Reply-To: <123060@nixpkgs.nixlore.dev>
References: <123060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123060#issuecomment-841600142
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123060` at 57af4ffe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fcl <https://gist.github.com/eb6338ce630a8d97ba2102151497a47b>

  2 packages built successfully:

- libccd
- octomap

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123060` at 57af4ffe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- fcl
- libccd
- octomap
