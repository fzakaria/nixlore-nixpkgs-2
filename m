From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: fix cross compilation
Date: Wed, 21 Sep 2022 12:23:19 +0000
Message-ID: <192167.c1253632477@nixpkgs.nixlore.dev>
In-Reply-To: <192167@nixpkgs.nixlore.dev>
References: <192167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192167#issuecomment-1253632477
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 192167` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- k3s

Note: I also did run cross compilation. (`nix build .#pkgsCross.aarch64-multiplatform.k3s`)
