From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firectl: 0.1.0 -> unstable-2022-03-01
Date: Fri, 22 Apr 2022 16:56:43 +0000
Message-ID: <169054.c1106695412@nixpkgs.nixlore.dev>
In-Reply-To: <169054@nixpkgs.nixlore.dev>
References: <169054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169054#issuecomment-1106695412
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiling the firectl package to aarch64-multiplatform works as well.

(`nix build github:blakesmith/nixpkgs/firectl_latest#pkgsCross.aarch64-multiplatform.firectl`)
