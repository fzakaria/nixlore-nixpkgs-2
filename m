From: "raehik" <raehik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: default GHC 9.2 -> 9.4, Stackage 21 and hackage update
Date: Tue, 15 Aug 2023 10:24:52 +0000
Message-ID: <240387.c1678722036@nixpkgs.nixlore.dev>
In-Reply-To: <240387@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387#issuecomment-1678722036
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`text-icu` and dependency errors on it should be fixed once cabal2nix uses https://github.com/NixOS/cabal2nix/commit/0365d9b77086d26ca5197fb48019cedbb0dce5d2 (unsure if it's connected to the Hackage release)
