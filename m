From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: fix cross-compilation
Date: Sat, 02 Jul 2022 21:37:51 +0000
Message-ID: <175058.c1172965234@nixpkgs.nixlore.dev>
In-Reply-To: <175058@nixpkgs.nixlore.dev>
References: <175058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175058#issuecomment-1172965234
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What build does this fix? `nix-build -A pkgsCross.aarch64-multiplatform.xorg.xorgserver` already works for me on master.
