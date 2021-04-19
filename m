From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.clion: add patchelf invocations for new binaries
Date: Mon, 19 Apr 2021 22:33:42 +0000
Message-ID: <119905.c822831909@nixpkgs.nixlore.dev>
In-Reply-To: <119905@nixpkgs.nixlore.dev>
References: <119905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119905#issuecomment-822831909
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119905` at dd2c1dd5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jetbrains.clion <https://gist.github.com/1c55a890f287eb3e31566922abd05fc2>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119905` at dd2c1dd5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jetbrains.clion
