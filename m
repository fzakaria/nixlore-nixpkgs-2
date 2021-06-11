From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: 3.2.2 -> 3.2.4
Date: Fri, 11 Jun 2021 01:05:42 +0000
Message-ID: <126532.c859186389@nixpkgs.nixlore.dev>
In-Reply-To: <126532@nixpkgs.nixlore.dev>
References: <126532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126532#issuecomment-859186389
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126532` at 660be4bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mirage-im <https://gist.github.com/31bf9fcf7277c5129b0d2096f7fd45a5>

  17 packages built successfully:

- gomuks
- matrix-commander
- matrixcli
- mautrix-signal
- mautrix-whatsapp
- mtxclient
- neochat
- nheko
- opsdroid
- pantalaimon
- purple-matrix
- python38Packages.matrix-nio
- python38Packages.python-olm
- python39Packages.matrix-nio
- python39Packages.python-olm
- weechatScripts.weechat-matrix
- weechatScripts.weechat-matrix-bridge

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126532` at 660be4bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mirage-im <https://gist.github.com/de8d8a894a08e35522cb1d71c58f1858>

  18 packages built successfully:

- gomuks
- matrix-commander
- matrixcli
- mautrix-signal
- mautrix-whatsapp
- mtxclient
- neochat
- nheko
- olm
- opsdroid
- pantalaimon
- purple-matrix
- python38Packages.matrix-nio
- python38Packages.python-olm
- python39Packages.matrix-nio
- python39Packages.python-olm
- weechatScripts.weechat-matrix
- weechatScripts.weechat-matrix-bridge

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
