From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch broken on latest unstable
Date: Tue, 12 Jan 2021 14:44:41 +0000
Message-ID: <109092.c758703146@nixpkgs.nixlore.dev>
In-Reply-To: <109092@nixpkgs.nixlore.dev>
References: <109092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109092#issuecomment-758703146
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which CPU are you compiling on? We've found an issue that seems to occur only on an EPYC machine, and under very specific circumstances, so I wonder if this is the same issue.

`model name      : Intel(R) Core(TM) i5-6500 CPU @ 3.20GHz`
I have a Xeon E-2288G I can try it on too if needed!

> Because notmuch is a package, not a NixOS module. :)

Oh yeah duh, thanks, typo corrected!
