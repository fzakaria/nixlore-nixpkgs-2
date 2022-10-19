From: "Jan200101" <Jan200101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace PolyMC with successor
Date: Wed, 19 Oct 2022 06:58:14 +0000
Message-ID: <196480.c1283524199@nixpkgs.nixlore.dev>
In-Reply-To: <196480@nixpkgs.nixlore.dev>
References: <196480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196480#issuecomment-1283524199
X-GitHub-Login: Jan200101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it is better to remove PolyMC for the time being and see how things develop.

A singular (and arguably minor) developer ousting an entire team for what appears to be a disagreement over ideologies/politics is not exactly invoking hope that the same dev will act in a trustworthy manner in the future.

<hr>

As Jason mentioned PolyMC uses a external server to aggregate various pieces of information from multiple sources (modloaders, required libraries, mojang, etc.) so in theory this developer has now the ability to push arbitrary code to users.

While malicious code could have been introduced before this, having had multiple developers that vetted for the meta server helped ensure that its contents are safe/sane.
