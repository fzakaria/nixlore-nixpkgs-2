From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stale bot: TL;DR
Date: Tue, 20 Oct 2020 17:47:56 +0000
Message-ID: <100462.c713031418@nixpkgs.nixlore.dev>
In-Reply-To: <100462@nixpkgs.nixlore.dev>
References: <100462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100462#issuecomment-713031418
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should move it into the manual as edolstra suggests. Then the bot message can be much more minimal.

I have a problem with this in that I cannot remember once having had an experience where I would have found what I have been looking for quickly in the current manual. Hence, I think the manual is not the right place. Something akin to a top level `CONTRIBUTING.md` would be a thing which people coming from other ecosystems would expect to find.

Anyway, since this change is small and incremental and fulfills its immediate purpose in it's current shape, let's not overload it.

So sorting out the manual/contributing.md question should be approached in a follow up PR. (possibly embedded in the context of an onboarding experience overhaul).
