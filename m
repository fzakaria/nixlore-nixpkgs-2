From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: use fetchpatch's `relative` argument
Date: Sat, 26 Mar 2022 09:07:37 +0000
Message-ID: <165823.c1079645556@nixpkgs.nixlore.dev>
In-Reply-To: <165823@nixpkgs.nixlore.dev>
References: <165823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165823#issuecomment-1079645556
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build haskellPackages.reflex-dom-core haskellPackages.Spock-core haskellPackages.hls-test-utils haskellPackages.moto-postgresql haskellPackages.moto haskellPackages.amazonka haskellPackages.jsaddle-webkit2gtk haskellPackages.llvm-hs-pure haskellPackages.composite-base  haskellPackages.servant-server
@ofborg build haskellPackages.ghc-bignum
