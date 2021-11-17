From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] haskellPackages: update stackage and hackage
Date: Wed, 17 Nov 2021 14:28:23 +0000
Message-ID: <145582.c971634094@nixpkgs.nixlore.dev>
In-Reply-To: <145582@nixpkgs.nixlore.dev>
References: <145582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145582#issuecomment-971634094
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> language-nix runs into a flaky dependency it seems. [nick8325/quickcheck#13 (comment)](https://github.com/nick8325/quickcheck/pull/13#issuecomment-971622944)

I believe this is <https://gitlab.haskell.org/ghc/ghc/-/issues/20594#note_388425> and is not flaky at all.
