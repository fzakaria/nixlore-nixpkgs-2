From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap Reform and aarch64-linux's GCC Upgrade
Date: Sat, 07 Jan 2023 21:35:04 +0000
Message-ID: <208412.c1374620305@nixpkgs.nixlore.dev>
In-Reply-To: <208412@nixpkgs.nixlore.dev>
References: <208412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208412#issuecomment-1374620305
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should also add that I ran into this problem six months ago [here](https://github.com/NixOS/nixpkgs/pull/170857#issuecomment-1170558348), and seriously considered taking on # 6.

But I was kind of demotivated by the general [indifference](https://github.com/NixOS/nixpkgs/pull/170857#issuecomment-1113965265) to the problems caused by frankenstein-compilation.  And a few of my recent major-project PRs have languished for 6+ months, requiring constant rebasing, which is further-demotivating.

If there is now a general appreciation of why this is a problem, and people willing to allocate time to reviewing the resulting PR, I could take this up again.  Would likely be aiming for right *after* 23.05, in the brief "it's (almost) okay to break stuff" window after the release.
