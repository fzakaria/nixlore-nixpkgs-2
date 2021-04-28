From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-watch: from 7.6.1 to 7.8.0 + fix builds
Date: Wed, 28 Apr 2021 00:00:50 +0000
Message-ID: <120953.c828039635@nixpkgs.nixlore.dev>
In-Reply-To: <120953@nixpkgs.nixlore.dev>
References: <120953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120953#issuecomment-828039635
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120953` at 4400fc70 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cargo-watch <https://gist.github.com/9a401e49782fdf474e5e4a41f0cadd4f>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120953` at 4400fc70 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cargo-watch <https://gist.github.com/964c676532e7f662ea80e9bcd64edb52>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
