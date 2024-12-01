From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spamassassin
Date: Sun, 01 Dec 2024 14:36:37 +0000
Message-ID: <243129.c2509796663@nixpkgs.nixlore.dev>
In-Reply-To: <243129@nixpkgs.nixlore.dev>
References: <243129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243129#issuecomment-2509796663
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too encountered this error, only when using `nixos-rebuild` and not when using plain `nix build` on the Nixpkgs checkout... Could it be related to https://github.com/NixOS/nix/issues/7154 ?
