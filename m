From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: fix builds on non-x86_64-linux platforms
Date: Mon, 16 Nov 2020 23:02:37 +0000
Message-ID: <103973.c728382264@nixpkgs.nixlore.dev>
In-Reply-To: <103973@nixpkgs.nixlore.dev>
References: <103973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103973#issuecomment-728382264
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it doesn't have any support for that right now

@timokau @kisik21 My request isn't to allow the bot to auto-merge (that'd be nice for another day), but to address the fact that the [usage](https://github.com/timokau/marvin-mk2/blob/deployed/USAGE.md) doesn't describe what to do. It says:

> if the PR has been reviewed and the reviewer would merge this PR if they could, but does not have the permission to do so

so the first thing any commiter is thinking is _"'does not have the permission to do so'_ doesn't apply to me, so what do I do now, well the document doesn't say, so I guess ... nothing?"

If "nothing" is the right answer, it'd still be nice to write that into the doc.
