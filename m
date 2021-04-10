From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates haskellPackages.lzma hydra build fail
Date: Sat, 10 Apr 2021 20:04:51 +0000
Message-ID: <118996.c817195502@nixpkgs.nixlore.dev>
In-Reply-To: <118996@nixpkgs.nixlore.dev>
References: <118996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118996#issuecomment-817195502
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally and can confirm that <https://github.com/NixOS/cabal2nix/pull/488> fixes `haskellPackages.lzma`. Any other aliases that affect us?
