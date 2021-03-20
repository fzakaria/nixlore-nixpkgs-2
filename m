From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] Update Haskell package set to Stackage Nightly 2021-03-21 (plus other fixes)
Date: Sat, 20 Mar 2021 12:57:39 +0000
Message-ID: <116965.c803314589@nixpkgs.nixlore.dev>
In-Reply-To: <116965@nixpkgs.nixlore.dev>
References: <116965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116965#issuecomment-803314589
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

niv has been fixed on `master` (#117023), we should port the fix to `haskell-updates` or merge `master` into here.

Also wondering whether it might be the lesser evil to downgrade optparse-applicative?
