From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llfuse: 1.3.8 -> 1.4.1
Date: Fri, 26 Mar 2021 12:36:15 +0000
Message-ID: <117684.c808182133@nixpkgs.nixlore.dev>
In-Reply-To: <117684@nixpkgs.nixlore.dev>
References: <117684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117684#issuecomment-808182133
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117684` at d735efc8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- s3ql <https://gist.github.com/c2182a2644b9188375be92e533f76906>

  4 packages built successfully:

- borgbackup
- borgmatic
- python38Packages.llfuse
- python39Packages.llfuse

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117684` at d735efc8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- s3ql <https://gist.github.com/81ee348522fd8f63351f4ce114d98d53>

  1 package skipped due to time constraints:

- pika-backup

  4 packages built successfully:

- borgbackup
- borgmatic
- python38Packages.llfuse
- python39Packages.llfuse

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
