From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-ctags: 5.9.20201206.0 -> 5.9.20210411.0
Date: Tue, 13 Apr 2021 03:03:32 +0000
Message-ID: <119278.c818396279@nixpkgs.nixlore.dev>
In-Reply-To: <119278@nixpkgs.nixlore.dev>
References: <119278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119278#issuecomment-818396279
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119278` at 122cc5fc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- global <https://gist.github.com/9caa1910f127432f634f7e00f8bf82ca>
- universal-ctags <https://gist.github.com/6fe8fea3005a23fe8fb781ad2f224df4>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119278` at 122cc5fc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- global
- universal-ctags
