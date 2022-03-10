From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghc 9.2 overrides
Date: Thu, 10 Mar 2022 20:11:16 +0000
Message-ID: <163560.c1064460579@nixpkgs.nixlore.dev>
In-Reply-To: <163560@nixpkgs.nixlore.dev>
References: <163560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163560#issuecomment-1064460579
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can just say that I have used this technique for quite a while and never had issues with it. I am certain that commits have stayed accessible this way after they were unreachable from any tag or branch on github. I can‘t find sources on the internet which confirm that github never garbage collects, but all rumors I heard go in that direction.

Apparently those commits can be deleted, but only by contacting github support or deleting the repo.
https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository
