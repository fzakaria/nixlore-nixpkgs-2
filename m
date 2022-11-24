From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.hnix: 0.14.0.8 -> 0.16
Date: Thu, 24 Nov 2022 15:18:49 +0000
Message-ID: <202688.c1326584376@nixpkgs.nixlore.dev>
In-Reply-To: <202688@nixpkgs.nixlore.dev>
References: <202688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202688#issuecomment-1326584376
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working:

* [ ] yarn2nix https://github.com/Profpatsch/yarn2nix/issues/77
* [x] dhall-nix https://github.com/dhall-lang/dhall-haskell/issues/2472
* [x] dhall-nixpkgs https://github.com/dhall-lang/dhall-haskell/issues/2472
* [ ] update-nix-fetchgit https://github.com/expipiplus1/update-nix-fetchgit/issues/72

Rest of the [reverse deps](https://packdeps.haskellers.com/reverse/hnix) seem to be broken or irrelevant for unrelated reasons.
