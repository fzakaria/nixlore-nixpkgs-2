From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: devilutionx fails to build on master and release-20.09
Date: Tue, 20 Oct 2020 16:05:41 +0000
Message-ID: <98242.c712960394@nixpkgs.nixlore.dev>
In-Reply-To: <98242@nixpkgs.nixlore.dev>
References: <98242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98242#issuecomment-712960394
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the latest master from devilutionx and it builds with dynamic SDL2, thx to this [commit](https://github.com/diasurgical/devilutionX/commit/432fbc8ef7b98e567b08e44ce91b198374a5ff01). 

I tested it and everything seems to be working well.

Is it ok if I create a PR that builds this version, referenced by this particular commit? Or should we wait for a new release of devilutionx?
