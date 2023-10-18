From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/generic/make-derivation.nix: always set NIX_HARDENING_ENABLE
Date: Wed, 18 Oct 2023 22:53:18 +0000
Message-ID: <206490.c1769525200@nixpkgs.nixlore.dev>
In-Reply-To: <206490@nixpkgs.nixlore.dev>
References: <206490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206490#issuecomment-1769525200
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This almost certainly will cause problems with fortran, have addressed some of them in #259070
