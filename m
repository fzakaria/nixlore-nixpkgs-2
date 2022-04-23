From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python fixes
Date: Sat, 23 Apr 2022 23:27:57 +0000
Message-ID: <169681.c1107665026@nixpkgs.nixlore.dev>
In-Reply-To: <169681@nixpkgs.nixlore.dev>
References: <169681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169681#issuecomment-1107665026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In order to make this more manageable to run nixpkgs-review, I think it'd be simpler if we did separate, smaller PRs for each commit. Is there a reason these changes need to be in a single PR?

I am lazy and normally no one takes a look anyway.

> Running nixpkgs-review has gotten stuck building openmoji. (Is there a build timeout feature?) But it appears there's 118 failures. We should sort through to figure out which if any of these are new and which are existing.
>
> Here's an abridged error log: [gist.github.com/samuela/f4dad8455762fe70ef44044140081814](https://gist.github.com/samuela/f4dad8455762fe70ef44044140081814)

That is 100% pre existing and unrelated to my changes.
