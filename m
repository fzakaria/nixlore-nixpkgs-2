From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.kimageformats: fix CVE-2021-36083
Date: Tue, 13 Jul 2021 19:01:55 +0000
Message-ID: <130115.c879326968@nixpkgs.nixlore.dev>
In-Reply-To: <130115@nixpkgs.nixlore.dev>
References: <130115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130115#issuecomment-879326968
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130115` at d860d5e8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.kimageformats <https://gist.github.com/74d7d65e029db1dec1bf3dca2b8fb4e2>

  3 packages built successfully:

- libsForQt5.kimageformats (libsForQt515.kimageformats ,plasma5Packages.kimageformats)
- libsForQt514.kimageformats
- photoqt

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130115` at d860d5e8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.kimageformats <https://gist.github.com/ecd0c50cab2fa802ced1b74ec205b50a>

  3 packages built successfully:

- libsForQt5.kimageformats (libsForQt515.kimageformats ,plasma5Packages.kimageformats)
- libsForQt514.kimageformats
- photoqt

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
