From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `./pkgs/development/node-packages/generate.sh` never ends
Date: Wed, 17 May 2023 22:32:22 +0000
Message-ID: <232411.c1552169526@nixpkgs.nixlore.dev>
In-Reply-To: <232411@nixpkgs.nixlore.dev>
References: <232411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232411#issuecomment-1552169526
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Speaking of npm, would there be any chance we see the pnpm toolkit introduced to nix build procedure, perhaps somethinig like buildPnpmPackage? I vaguely recall seeing an issue/discussion on it, but couldn't find it with a quick search.

It's on the roadmap, but not a current focus (the npm tooling is still busted enough as-is...)

We're gonna start tracking that in #231513
