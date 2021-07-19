From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: 40.2 -> 40.4
Date: Mon, 19 Jul 2021 05:20:19 +0000
Message-ID: <130600.c882246867@nixpkgs.nixlore.dev>
In-Reply-To: <130600@nixpkgs.nixlore.dev>
References: <130600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130600#issuecomment-882246867
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130600` at edcce0c0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/d02c8dc9771542601b7b10c71f8cbbe1>

  5 packages built successfully:

- denemo
- evince (gnome.evince)
- glom
- gnome.gnome-books
- gnome.sushi

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130600` at edcce0c0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/15b716c4fe0c89fbb92147b0f99d9bd8>

  5 packages built successfully:

- denemo
- evince (gnome.evince)
- glom
- gnome.gnome-books
- gnome.sushi

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
