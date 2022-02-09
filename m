From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/plasma5: 5.23.5 -> 5.24.0
Date: Wed, 09 Feb 2022 00:37:47 +0000
Message-ID: <158716.c1033204623@nixpkgs.nixlore.dev>
In-Reply-To: <158716@nixpkgs.nixlore.dev>
References: <158716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158716#issuecomment-1033204623
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you build and test yourself, or do you think that based on the comments on the issue? Because the devs there don't seem to use NixOS, and I think this may be a downstream issue with NixOS, so just upgrading to git wouldn't solve it. But if you have tested, then maybe it's effectively the case, and I'd proceed to bisect to try to backport the fix.

I did build and test myself, but on Gentoo, not on NixOS ....
Sorry, I am still new to NixOS and don't know how to test plasma git yet.

But the same happens on Gentoo (meaning the bug, so i don't think its a NixOS thing if its reproducible on other distributions)
