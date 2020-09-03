From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: mention sorting attribute names
Date: Thu, 03 Sep 2020 19:51:20 +0000
Message-ID: <96877.c686720596@nixpkgs.nixlore.dev>
In-Reply-To: <96877@nixpkgs.nixlore.dev>
References: <96877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96877#issuecomment-686720596
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think its mostly a matter of preference, at least for me it is. It has happened more than once a package was in the set twice, but under a slightly different name (capitalized or not). This you would spot sooner in case of a sorted list, but its rare it happens.

I have similar feelings. Making it easier to find packages helps with additions, modifications, and removals. 

The "hard work" has already been done, I just want it to be more official.

> The entire "where do I place my attribute"-thing wouldn't be necessary without it.

This was added under the "contributing guidelines" and I think it makes more sense if you look at the rendered document. https://github.com/NixOS/nixpkgs/blob/6bc12c461ff497f1c6bafeebca02033bea7b396b/doc/languages-frameworks/python.section.md#contributing-guidelines
