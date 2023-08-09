From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Wed, 09 Aug 2023 18:12:01 +0000
Message-ID: <246447.c1671910404@nixpkgs.nixlore.dev>
In-Reply-To: <246447@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#issuecomment-1671910404
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@miangraham Shouldn't the NixOS test have prevented that? It only sets `enable = true`: https://github.com/NixOS/nixpkgs/blob/a378e68497eba05b76aa3790e8416fef6e7370d3/nixos/tests/invidious.nix#L9-L11
