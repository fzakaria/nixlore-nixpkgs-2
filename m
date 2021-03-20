From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] Update Haskell package set to Stackage Nightly 2021-03-21 (plus other fixes)
Date: Sat, 20 Mar 2021 13:14:22 +0000
Message-ID: <116965.c803317166@nixpkgs.nixlore.dev>
In-Reply-To: <116965@nixpkgs.nixlore.dev>
References: <116965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116965#issuecomment-803317166
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > darcs (cryptonite dep bump patch emailed upstream)
> 
> Would you mind making a PR for master with the fixed darcs and a hackage set update? A broken `darcs` on master sounds like something we would like to avoid.

Not at all. Should be just a jailbreak. I have couple more fixes to PR as well.

Broken darcs is pretty bad since you can't clone darcs repo to fix it.. :smile:
