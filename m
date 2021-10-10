From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configuration-ghc-9.2.x.nix: overrides
Date: Sun, 10 Oct 2021 21:22:15 +0000
Message-ID: <141095.c939555093@nixpkgs.nixlore.dev>
In-Reply-To: <141095@nixpkgs.nixlore.dev>
References: <141095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141095#issuecomment-939555093
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased your PR ~~with an additional fix~~ on `haskell-updates` (eval should now be clean). Will look into packages we could test for GHC 9.2.1 on Hydra tomorrow, so we'll start getting CI (and binary cache) for the 9.2.1 set.
