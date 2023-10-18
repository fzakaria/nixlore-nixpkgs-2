From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/generic/make-derivation.nix: always set NIX_HARDENING_ENABLE
Date: Wed, 18 Oct 2023 20:20:48 +0000
Message-ID: <206490.r1686069240@nixpkgs.nixlore.dev>
In-Reply-To: <206490@nixpkgs.nixlore.dev>
References: <206490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206490#pullrequestreview-1686069240
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, I've successfully built
* firefox
* chromium
* openssh
* sway
* qemu

on an x86_64-linux and everything seems to work.

Reviewed-by: chivay <chivay@users.noreply.github.com>
