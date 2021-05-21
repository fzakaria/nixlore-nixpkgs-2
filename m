From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimalIso: remove ruby2.7
Date: Fri, 21 May 2021 15:14:20 +0000
Message-ID: <123502.c846024278@nixpkgs.nixlore.dev>
In-Reply-To: <123502@nixpkgs.nixlore.dev>
References: <123502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123502#issuecomment-846024278
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #123279 is the last staging-next before branch-off AFAICT, so targeting staging would miss it.
> Minimal ISO r13y PRs were in the 21.05 milestone IIRC, so this should go in before too.

Yea, but the builders are still having a hard time buildilng everything. I would rather have this go into staging, and then do a backport to staging-21.05.

EDIT: writing is hard
