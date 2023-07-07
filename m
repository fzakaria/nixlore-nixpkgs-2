From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lemmy: Add release candidates
Date: Fri, 07 Jul 2023 10:33:28 +0000
Message-ID: <241858.c1625209380@nixpkgs.nixlore.dev>
In-Reply-To: <241858@nixpkgs.nixlore.dev>
References: <241858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241858#issuecomment-1625209380
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you want to do about the new RC versions coming in, are you happy to test them ?

In the immediate term I have show stopper bugs in deploying an instance that are solved by using a release candidate.
I will be testing them on my personal instance.

> I'm personally not a fan of the one letter variable names

Good point. I've refactored the script so the only one-letter variable is now an iteration counter.

> Would you like to become a maintainer ?

Yes! I added myself.
