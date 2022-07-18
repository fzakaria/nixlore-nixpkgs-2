From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.monad-control-identity: mark as unbroken
Date: Mon, 18 Jul 2022 22:25:53 +0000
Message-ID: <182006.c1188384623@nixpkgs.nixlore.dev>
In-Reply-To: <182006@nixpkgs.nixlore.dev>
References: <182006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182006#issuecomment-1188384623
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PRs like this should target the haskell-updates branch. Also you can run
`maintainers/scripts/haskell/regenerate-hackage-packages.sh` if you want.

I will cherry-pick this on top of that branch.
