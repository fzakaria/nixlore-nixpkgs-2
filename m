From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc942: make it work
Date: Sun, 02 Oct 2022 11:49:44 +0000
Message-ID: <191618.r1127629486@nixpkgs.nixlore.dev>
In-Reply-To: <191618@nixpkgs.nixlore.dev>
References: <191618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191618#pullrequestreview-1127629486
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is a good basis now, although probably for some of the override a version upgrade may also do the trick at this point. Cleaning up such things would be nice, but is likely not required, since the would need to be cleaned up when we upgrade to 9.2 either way (which is likely not that far away).

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
