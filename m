From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] python310Packages.nbconvert: use mistune 2.x
Date: Sat, 20 Aug 2022 11:30:26 +0000
Message-ID: <187550.c1221297741@nixpkgs.nixlore.dev>
In-Reply-To: <187550@nixpkgs.nixlore.dev>
References: <187550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187550#issuecomment-1221297741
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No, we cannot use multiple versions of a package in the package set.
> 
> Fact is that we already do so in the case of mistune since @SuperSandro2000 merged #117917.

Then that's an error. It does not make it an excuse to make the same mistake elsewhere.
