From: "N-R-K" <N-R-K@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: Revert add an option to let user use offensive
Date: Wed, 16 Nov 2022 17:32:00 +0000
Message-ID: <201391.c1317395950@nixpkgs.nixlore.dev>
In-Reply-To: <201391@nixpkgs.nixlore.dev>
References: <201391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201391#issuecomment-1317395950
X-GitHub-Login: N-R-K
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the nastiness of what's in there voids the usual maintainer guarantee/responsibility/desire to make things configurable.

Which is why it's not enabled by default. If someone *wants* offensive jokes, it's entirely their decision - why assume that you know what the user wants more than they do? It's very condescending.

> The swastika makes it actually illegal in Germany! You can't really claim that it's there for educational or artistic purposes (the only allowed exceptions).

Unless germany has a well defined meaning for "artistic purpose", it leaves a pretty broad door open for jokes/comedy, does it not?

Also as [@azahi already pointed out](https://github.com/NixOS/nixpkgs/pull/201391#issuecomment-1317344323) once you start removing packages because it might be illegal in ${some_country} you'll step into a pretty bad rabbit hole. There are hundreds of countries out there - with plenty of questionable laws.
