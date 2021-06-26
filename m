From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: Allow having custom /opt in the FHS environment
Date: Sat, 26 Jun 2021 06:04:24 +0000
Message-ID: <128126.c868954185@nixpkgs.nixlore.dev>
In-Reply-To: <128126@nixpkgs.nixlore.dev>
References: <128126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128126#issuecomment-868954185
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128126` at e5299631 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ovftool

  1 package failed to build:

- quartus-prime-lite <https://gist.github.com/2a7b4c0207ece034603478cf5921e712>

  2 packages skipped due to time constraints:

- houdini
- plex

  28 packages built successfully:

- appimage-run
- arduino-ci
- arduino-cli
- bitscope.chart
- bitscope.console
- bitscope.display
- bitscope.dso
- bitscope.logic
- bitscope.meter
- bitscope.proto
- bitscope.server
- clonehero
- conda
- dropbox
- dropbox-cli
- esphome
- fahclient
- flutter (flutterPackages.stable)
- hover
- left4gore-bin
- lightworks
- mate.caja-dropbox
- platformio
- shticker-book-unwritten
- sidequest
- unvanquished
- vmware-horizon-client
- zulip

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
