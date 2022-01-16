From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] janet: 1.16.1 -> 1.20.0
Date: Sun, 16 Jan 2022 08:17:29 +0000
Message-ID: <150618.c1013831378@nixpkgs.nixlore.dev>
In-Reply-To: <150618@nixpkgs.nixlore.dev>
References: <150618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150618#issuecomment-1013831378
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested compilation on my M1 machine with `NIXPKGS_ALLOW_BROKEN=1 nix-build -A janet .` and `(+ 1 2 3)` and works fine 👍🏻
