From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohue: 2.2.0 -> 2.3.0
Date: Fri, 07 May 2021 07:33:22 +0000
Message-ID: <121993.c834136685@nixpkgs.nixlore.dev>
In-Reply-To: <121993@nixpkgs.nixlore.dev>
References: <121993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121993#issuecomment-834136685
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121993` at 444862ee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/2d30d340e967391d1f66de73d81a745b>

  2 packages built successfully:

- python38Packages.aiohue
- python39Packages.aiohue

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121993` at 444862ee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant

  2 packages built successfully:

- python38Packages.aiohue
- python39Packages.aiohue

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
