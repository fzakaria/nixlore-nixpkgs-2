From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.15.2 -> 0.15.3-3
Date: Wed, 25 May 2022 15:25:33 +0000
Message-ID: <174485.c1137436061@nixpkgs.nixlore.dev>
In-Reply-To: <174485@nixpkgs.nixlore.dev>
References: <174485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174485#issuecomment-1137436061
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps this is something that could be changed in https://github.com/ryantm/nixpkgs-update so that prereleases are omitted, at least for this package?

I imagine that would probably be the best solution, although I'm not familiar with the bot enough to know how easy implementing it would be.  At the very least, the bot/package is written in Haskell, so if someone from the PureScript community was interested in fixing this, I imagine they might not have too much trouble.
