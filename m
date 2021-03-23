From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] Update Haskell package set to Stackage Nightly 2021-03-21 (plus other fixes)
Date: Tue, 23 Mar 2021 09:25:52 +0000
Message-ID: <116965.c804750624@nixpkgs.nixlore.dev>
In-Reply-To: <116965@nixpkgs.nixlore.dev>
References: <116965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116965#issuecomment-804750624
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Broken darcs is pretty bad since you can't clone darcs repo to fix it.. smile

I've fixed darcs on master as it feels critical enough to warrant this kind of thing :) Sorry for the ensuing merge conflict, hope it's not too much trouble.

Fix for haskell-updates is #117296, I'm hoping we'll get an upstream issue tracker or patch URL until we merge.
