From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: inline patch
Date: Fri, 07 Jan 2022 01:35:51 +0000
Message-ID: <153489.c1007069405@nixpkgs.nixlore.dev>
In-Reply-To: <153489@nixpkgs.nixlore.dev>
References: <153489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153489#issuecomment-1007069405
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might get GC'ed eventually, if the branch containing it is removed (or force-pushed). I think it's safer to inline it.

Yeah I've seen branches from old PRs disappear.

Should we also link your PR that's still open and which will fix the issue upstream?
https://github.com/GoldenCheetah/GoldenCheetah/pull/3628
