From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.bayesian-optimization: Fix broken tests
Date: Tue, 06 Sep 2022 16:48:09 +0000
Message-ID: <181205.c1238406709@nixpkgs.nixlore.dev>
In-Reply-To: <181205@nixpkgs.nixlore.dev>
References: <181205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181205#issuecomment-1238406709
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything that prevents this to be merged?

@onny ping

> However, I don't think it is necessary, because the test suite (fixed by this PR) imports the package as well and does much more than the import test.

It's a different test level. Fairly simple to add it.
