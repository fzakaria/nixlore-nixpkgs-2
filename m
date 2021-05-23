From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: cross compilation
Date: Sun, 23 May 2021 12:38:39 +0000
Message-ID: <123712.c846556806@nixpkgs.nixlore.dev>
In-Reply-To: <123712@nixpkgs.nixlore.dev>
References: <123712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123712#issuecomment-846556806
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the future it might become possible due to the work of @Ericson2314 here: https://github.com/NixOS/nixpkgs/pull/88222. See also the related issue: https://github.com/NixOS/nixpkgs/issues/72868.

However, in the present day it's not possible and I think John Ericson is working hard to get the support upstream to prevent having to maintain a fork. It seems like upstream is not very willing to accept the patches though, so the process seems to be slow. As you can see in the PRs, the support is also not complete, so there's some work to do on that.

Any comments on this @Ericson2314 ? This is just my own interpretation of what's happening.

So in short: it's not possible right now, but might be in the future.
