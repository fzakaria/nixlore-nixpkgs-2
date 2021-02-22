From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fix idris with megaparsec override
Date: Mon, 22 Feb 2021 15:59:39 +0000
Message-ID: <114005.c783477765@nixpkgs.nixlore.dev>
In-Reply-To: <114005@nixpkgs.nixlore.dev>
References: <114005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114005#issuecomment-783477765
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cdepillabout, thanks for the direction. Is there a way I can manually run the re-generation script? When testing this, I'm still getting that megaparsec_8_0_0 is missing.

Running `hackage2nix` is explained here: <https://github.com/NixOS/cabal2nix/blob/master/hackage2nix/README.md>
