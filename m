From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.dropbox: 11.29.0 -> 11.30.0
Date: Mon, 25 Apr 2022 14:12:37 +0000
Message-ID: <169585.c1108631367@nixpkgs.nixlore.dev>
In-Reply-To: <169585@nixpkgs.nixlore.dev>
References: <169585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169585#issuecomment-1108631367
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems this package has no maintainers, so the only other option would be to ignore this package and leave it on a limbo, that is also not ideal.

I'm fine with automatically updating unmaintained packages when possible, but if `nixpkgs-review` shows that it breaks packages that *are* maintained, I question that decision.
 
> Can you add yourself as maintainer of this package if you care about it?

Sure. I'm already maintainer of some other `maestral` dependencies, I just never realized this one was unmaintained.
