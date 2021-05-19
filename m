From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.geopandas:_0.8.1_=E2=86=92_0.9.?= =?utf-8?q?0?=
Date: Wed, 19 May 2021 08:13:31 +0000
Message-ID: <123637.c843859678@nixpkgs.nixlore.dev>
In-Reply-To: <123637@nixpkgs.nixlore.dev>
References: <123637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123637#issuecomment-843859678
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 123637` at [c310a75](https://github.com/NixOS/nixpkgs/commit/c310a753ee55b7438cf8dbab7219a548a58c1a64) run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 2 packages marked as broken and skipped:
> 2 packages failed to build:
> 
> Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
> Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

Looks like Fiona dependency is broken on aarch64-linux.
