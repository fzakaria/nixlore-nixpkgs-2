From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: fix tests on Darwin
Date: Sun, 20 Feb 2022 10:25:08 +0000
Message-ID: <160959.c1046206695@nixpkgs.nixlore.dev>
In-Reply-To: <160959@nixpkgs.nixlore.dev>
References: <160959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160959#issuecomment-1046206695
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean does the build fail only on Darwin?

No, I mean "Is the build on Darwin broken and not just flaky?"



> I did it against staging because the rebuilds on Darwin was like 2,000 packages.

That doesn't really matter if all of these builds were broken before.
