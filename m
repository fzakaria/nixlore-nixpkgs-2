From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtmidi: Add patch for header location
Date: Mon, 22 Mar 2021 11:04:26 +0000
Message-ID: <117203.c803975949@nixpkgs.nixlore.dev>
In-Reply-To: <117203@nixpkgs.nixlore.dev>
References: <117203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117203#issuecomment-803975949
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117203` at e1bb6ce4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- giada

  2 packages failed to build:

- polyphone <https://gist.github.com/49f367cd20168549329b5c69d9e3aaea>
- vcv-rack <https://gist.github.com/25b193a350b0d8a889a91377cb7ee79f>

  5 packages built successfully:

- bambootracker
- csound-qt
- octavePackages.audio
- pianobooster
- rtmidi

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117203` at e1bb6ce4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- bambootracker
- csound-qt
- giada
- milkytracker
- octavePackages.audio
- pianobooster
- polyphone
- rtmidi
- vcv-rack
