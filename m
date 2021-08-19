From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/oidc-client: mark unbroken and dontCheck
Date: Thu, 19 Aug 2021 09:45:20 +0000
Message-ID: <134771.c901770452@nixpkgs.nixlore.dev>
In-Reply-To: <134771@nixpkgs.nixlore.dev>
References: <134771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134771#issuecomment-901770452
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chery-picked as b5c2212cdfceb727b072223e460eb7dcefbc4062, I've also regenerated the package set in the same commit and adjusted the commit message so it refers to the actual attribute name in the first part.

Note that I've done this on `haskell-updates` for now where we stabilize a package set update and merge a bundle of updates and fixes into `master`. Targeting all haskell related PRs there makes life a little easier for us.

Thanks for upstreaming this fix!
