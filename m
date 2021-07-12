From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Backport: vscodium 1.56.2 -> 1.57.0 -> 1.57.1 -> 1.58.0
Date: Mon, 12 Jul 2021 19:04:52 +0000
Message-ID: <130036.c878521258@nixpkgs.nixlore.dev>
In-Reply-To: <130036@nixpkgs.nixlore.dev>
References: <130036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130036#issuecomment-878521258
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I messed up the automatic backport of vscodium. I thought it was just a matter of adding the tag, but it looks like the bot is not creating the PR.
> 
> On another note, it looks like your branch has a litte too many unrelated commits.

Indeed, I created the PR against the `master` branch... this is why I guess it created so much mess.

I changed the base to `release-21.05` and everything seems to be fine.

Sorry all for the noise.
