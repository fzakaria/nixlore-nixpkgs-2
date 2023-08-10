From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: default GHC 9.2 -> 9.4, Stackage 21 and hackage update
Date: Thu, 10 Aug 2023 07:05:29 +0000
Message-ID: <240387.c1672673298@nixpkgs.nixlore.dev>
In-Reply-To: <240387@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387#issuecomment-1672673298
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For inline-c-cpp (cachix, …) on darwin we should solve https://github.com/NixOS/nixpkgs/issues/248304, but downgrading to 0.5.0.0 can be a stop gap solution.
