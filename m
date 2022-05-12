From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: show test outputs as they happen
Date: Thu, 12 May 2022 16:06:40 +0000
Message-ID: <172365.c1125175295@nixpkgs.nixlore.dev>
In-Reply-To: <172365@nixpkgs.nixlore.dev>
References: <172365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172365#issuecomment-1125175295
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, depending on the test suite. Spammy is, however, a trend with the decisions taken in `generic-builder.nix` (e.g. high Cabal configure verbosity).
