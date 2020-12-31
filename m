From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] autoconf: 2.69 -> 2.70
Date: Thu, 31 Dec 2020 10:16:16 +0000
Message-ID: <106663.c752914579@nixpkgs.nixlore.dev>
In-Reply-To: <106663@nixpkgs.nixlore.dev>
References: <106663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106663#issuecomment-752914579
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agreed, probably should have just exposed autoconf270; and switch the default much later.

I disagree. That’s just how we get stuck on old versions of things for years. There’s no reason to think that waiting a year or whatever would have made any difference to one package failing because nobody thought to test a cross image.
