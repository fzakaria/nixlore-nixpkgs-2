From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: 1.31.0-> 2.0.1
Date: Sat, 18 Feb 2023 20:02:45 +0000
Message-ID: <217002.c1435758027@nixpkgs.nixlore.dev>
In-Reply-To: <217002@nixpkgs.nixlore.dev>
References: <217002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217002#issuecomment-1435758027
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nix-build -A ntfy-sh` instead of `nixpkgs-review rev HEAD`, because the latter one attempts to rebuild world, which failed on `meson` on my laptop for some reason.
