From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] chromium: 94.0.4606.54 -> 94.0.4606.61
Date: Fri, 24 Sep 2021 15:50:42 +0000
Message-ID: <139329.c926734522@nixpkgs.nixlore.dev>
In-Reply-To: <139329@nixpkgs.nixlore.dev>
References: <139329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139329#issuecomment-926734522
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139329` at df409303 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- chromium <https://gist.github.com/a4a61e2de7ad3c96d13aa6dbe6512b0f>
- puppeteer-cli <https://gist.github.com/caf4cd0da640fd8a5a88f2ffde90aaf2>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
