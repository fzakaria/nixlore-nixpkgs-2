From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] sogo: 5.1.1 -> 5.2.0
Date: Fri, 20 Aug 2021 19:00:26 +0000
Message-ID: <134956.c902894370@nixpkgs.nixlore.dev>
In-Reply-To: <134956@nixpkgs.nixlore.dev>
References: <134956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134956#issuecomment-902894370
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes

It's not breaking. But as I said, SOGo upstream doesn't mark them. None of the changes in the changelog looked like a security fix to me and we can wait a bit and do some more testing, but I'd still prefer the newest SOGo version on nixpkgs release branches.
