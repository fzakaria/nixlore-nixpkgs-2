From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] haskellPackages: update hackage and stackage; GHC 9.2.4
Date: Sun, 31 Jul 2022 20:19:01 +0000
Message-ID: <184194.c1200492914@nixpkgs.nixlore.dev>
In-Reply-To: <184194@nixpkgs.nixlore.dev>
References: <184194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184194#issuecomment-1200492914
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only blocker I'm aware of is https://github.com/wz1000/HieDb/issues/46 which breaks HLS. Not sure how bad this issue is nor how it impacts haskell-language-server exactly.
