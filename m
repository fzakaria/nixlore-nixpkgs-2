From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzrtp: 4.5.10 -> 5.0.0
Date: Sat, 10 Jul 2021 00:51:39 +0000
Message-ID: <129764.c877526172@nixpkgs.nixlore.dev>
In-Reply-To: <129764@nixpkgs.nixlore.dev>
References: <129764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129764#issuecomment-877526172
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129764` at 134ff284 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- liblinphone <https://gist.github.com/cbeb52e51e32291490275f1c55ef20a3>
- linphone <https://gist.github.com/944e66450d3e73aa3e46aeea87e62753>

  4 packages built successfully:

- bzrtp
- mediastreamer
- mediastreamer-openh264
- msilbc

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
