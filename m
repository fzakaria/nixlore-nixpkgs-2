From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] wireshark: 3.4.5 -> 3.4.6
Date: Sat, 05 Jun 2021 16:36:27 +0000
Message-ID: <125799.c855264066@nixpkgs.nixlore.dev>
In-Reply-To: <125799@nixpkgs.nixlore.dev>
References: <125799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125799#issuecomment-855264066
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125799` at 4e07629d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ostinato <https://gist.github.com/115df3a36e7e8e798015c239b4764bde>

  5 packages built successfully:

- compactor
- termshark
- wifite2
- wireshark (wireshark-qt)
- wireshark-cli

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125799` at 4e07629d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ostinato <https://gist.github.com/8cc9b44683ba1d926284f25dab31ce23>

  6 packages built successfully:

- compactor
- haka
- termshark
- wifite2
- wireshark (wireshark-qt)
- wireshark-cli

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
