From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 18:12:40 +0000
Message-ID: <196624.c1282813642@nixpkgs.nixlore.dev>
In-Reply-To: <196624@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#issuecomment-1282813642
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might've messed up adding the backport with how close it is to 22.11 - @SuperSandro2000 removed my backport tag on the PR this depends on.

Alright

If we're not able to backport that PR, we can't backport this one. I'll wait on Sandro to either remove the tag or [give the go-ahead to] backport #193038 before changing the release notes back, but one of those needs to be done before this is merged
