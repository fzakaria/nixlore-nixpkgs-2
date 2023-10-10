From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] xivlauncher: 1.0.3 -> 1.0.6
Date: Tue, 10 Oct 2023 22:44:59 +0000
Message-ID: <259467.c1756379088@nixpkgs.nixlore.dev>
In-Reply-To: <259467@nixpkgs.nixlore.dev>
References: <259467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259467#issuecomment-1756379088
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a volunteer and help with some reviews/merges and maintaining some packages; as such my opinions (and code review) is solely mine and there are many other committers, please don't consider this review as authoritative or representing nixos foundation or other commiters.

However, there is an expectation that what committers merge adheres to the contributing guidelines so it is very likely others will request the same during review.

There are two places I know of and have used in the past to request reviewers:

- Matrix channel ( https://app.element.io/#/room/#dev:nixos.org )
- Discourse "PRs ready for review" thread ( https://discourse.nixos.org/t/prs-ready-for-review/3032/2700 )

Here is a recent manual PR example with a similar situation (missing previous backport) made with `git cherry-pick -x`: https://github.com/NixOS/nixpkgs/pull/260143
