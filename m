From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.fdkaac:_0.3.2_=E2=86=92_0.3.3?=
Date: Sun, 22 Jan 2023 00:57:17 +0000
Message-ID: <211883.c1399369195@nixpkgs.nixlore.dev>
In-Reply-To: <211883@nixpkgs.nixlore.dev>
References: <211883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211883#issuecomment-1399369195
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 211883"` didn't tried to build any packages. Can you review a pr number ?

I fetched your branch and build with `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` and it seems fine on `x86_64-darwin`.
