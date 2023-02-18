From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcaddy: 0.3.1 -> 0.3.2, add indeednotjames as maintainer
Date: Sat, 18 Feb 2023 17:16:50 +0000
Message-ID: <215133.c1435720512@nixpkgs.nixlore.dev>
In-Reply-To: <215133@nixpkgs.nixlore.dev>
References: <215133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215133#issuecomment-1435720512
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We usually only backport bug and security fixes, not regular patch updates. I didn't find anything in the PR body that justified the backport so I removed the backport label as usual.

That's *just not true*. We backport more or less anything that wants to be backported that isn't breaking.

> We don't need to be to strict about commit messages. If people split it then that's fine, if not and the changes are small enough, then that's fine, too. I don't expect people to have the time and motivation to fix their commit messages multiple times unless they are really not that great or completely wrong.

I will simply restate my previous statement, as it is still true:

Hard disagree. We're a large enough project and things like confusing commits that don't focus on what they state they do are not acceptable, IMO.

Oh, and also: every time I've asked people to fix their commits, they not only do it, but also mostly agree with me! 

> Mostly because the changes are uncontroversial and I didn't want to leave the author in limbo state with their PR.

Doesn't mean you have to go and merge something that I touched not even hours before, but you already apologized for this, so shrug.
