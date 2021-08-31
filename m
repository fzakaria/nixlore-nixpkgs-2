From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 27.0.0 -> 27.0.1
Date: Tue, 31 Aug 2021 11:08:57 +0000
Message-ID: <136181.c909136147@nixpkgs.nixlore.dev>
In-Reply-To: <136181@nixpkgs.nixlore.dev>
References: <136181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136181#issuecomment-909136147
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136181` at 57c19d93 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- obs-studio-plugins.obs-ndi <https://gist.github.com/5973e09a536585815f762b20776c2118>

  8 packages built successfully:

- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.wlrobs

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
