From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparkleshare: Add git-lfs dependency.
Date: Sat, 05 Sep 2020 21:21:12 +0000
Message-ID: <97239.c687664700@nixpkgs.nixlore.dev>
In-Reply-To: <97239@nixpkgs.nixlore.dev>
References: <97239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97239#issuecomment-687664700
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the error reported seems to be unrelated but I'll take a look (or just try rebasing) when I get a chance. It might be a dependency of `git-lfs` that is already broken?

I can confirm that I am running this build on my NixOS desktop and it is working.
