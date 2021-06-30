From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-flashback: backport gnome-flashback and panel fixes
Date: Wed, 30 Jun 2021 01:58:32 +0000
Message-ID: <128635.c871039174@nixpkgs.nixlore.dev>
In-Reply-To: <128635@nixpkgs.nixlore.dev>
References: <128635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128635#issuecomment-871039174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128635` at c33a650a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- xmonad_log_applet <https://gist.github.com/bed2882a19539f22bf46a9236519fa39>

  4 packages built successfully:

- gnome.gnome-applets
- gnome.gnome-flashback
- gnome.gnome-panel
- nixos-install-tools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128635` at c33a650a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- xmonad_log_applet <https://gist.github.com/98c90e3c369a5ce42c489e35b9690ee1>

  4 packages built successfully:

- gnome.gnome-applets
- gnome.gnome-flashback
- gnome.gnome-panel
- nixos-install-tools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
