From: "Prism019" <Prism019@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 and GTK4 applications fail to display Noto CJK fonts.
Date: Sat, 03 Dec 2022 05:04:49 +0000
Message-ID: <204181.c1336061423@nixpkgs.nixlore.dev>
In-Reply-To: <204181@nixpkgs.nixlore.dev>
References: <204181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204181#issuecomment-1336061423
X-GitHub-Login: Prism019
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have a test for this: `nixosTests.noto-fonts`, would you mind building the test to see if it reproduce?

Apologies, I can't seem to figure out how to do that! I ran the `Reproduce locally` command from Hydra, and it seems to have just output a nix store path. Inside is `nix-support/hydra-{aggregate-constituents,build-products}`.
