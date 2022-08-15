From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Mon, 15 Aug 2022 20:15:18 +0000
Message-ID: <182409.c1215744027@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1215744027
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I take a look at .net 7.  In the meantime, I started working on some basic tests:

https://github.com/corngood/nixpkgs/commit/71265892af2596a116a7d8919dacbce514c0fdbf

It may be impossible to cover .net 7 right now, but if we could have tests that confirm this works on various sdks in the future, I think that would be good.
