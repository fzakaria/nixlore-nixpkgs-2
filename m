From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools.nix: fix for wrapped gzip
Date: Sat, 21 Jan 2023 15:35:46 +0000
Message-ID: <211948.c1399272690@nixpkgs.nixlore.dev>
In-Reply-To: <211948@nixpkgs.nixlore.dev>
References: <211948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211948#issuecomment-1399272690
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Validated by `$ nix build --no-link -f pkgs/stdenv/linux/make-bootstrap-tools.nix bootstrapTools`. Built fine on `x86_64-linux`.
