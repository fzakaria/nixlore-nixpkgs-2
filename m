From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: 5.0.2 -> 7.0.4, iosevka-bin: 5.0.5 -> 7.0.4
Date: Sat, 12 Jun 2021 18:44:50 +0000
Message-ID: <126664.c860093283@nixpkgs.nixlore.dev>
In-Reply-To: <126664@nixpkgs.nixlore.dev>
References: <126664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126664#issuecomment-860093283
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126664` at 410b187b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vscode-extensions.vadimcn.vscode-lldb <https://gist.github.com/31f88c5e54737f591888c418aa859c1b>

  3 packages skipped due to time constraints:

- iosevka
- iosevka-bin
- lumo

  7 packages built successfully:

- bat-extras.prettybat
- discourse
- nixos-install-tools
- parity-ui
- teleprompter
- vscode-extensions.matklad.rust-analyzer
- zerobin

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
