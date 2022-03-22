From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.HaskellNet-SSL: mark unbroken
Date: Tue, 22 Mar 2022 14:27:50 +0000
Message-ID: <165274.c1075252105@nixpkgs.nixlore.dev>
In-Reply-To: <165274@nixpkgs.nixlore.dev>
References: <165274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165274#issuecomment-1075252105
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that HaskellNet seems to be broken immediately in `haskell-updates` since it has a restrictive upper bound on base.
