From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Wed, 21 Dec 2022 21:22:39 +0000
Message-ID: <206949.c1362101504@nixpkgs.nixlore.dev>
In-Reply-To: <206949@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#issuecomment-1362101504
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I am a bit troubled by the fact that fetchegg uses chicken-install -r for its job.

I'm curious why this bothers you.  It seems like the highest level method of fetching an egg.  Out of all the methods it seems like the one most likely to keep working long-term.
