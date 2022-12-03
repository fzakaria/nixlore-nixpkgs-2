From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cryptonite: fix compilation with avx
Date: Sat, 03 Dec 2022 07:11:11 +0000
Message-ID: <204239.c1336101439@nixpkgs.nixlore.dev>
In-Reply-To: <204239@nixpkgs.nixlore.dev>
References: <204239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204239#issuecomment-1336101439
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think cryptonite is already building on the `haskell-updates` branch.  Is it building right now without avx, is that why this patch is needed?  Do you have a personal overlay where you enable avx for all of nixpkgs?
