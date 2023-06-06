From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document how to leverages packages with extensions.
Date: Tue, 06 Jun 2023 09:53:50 +0000
Message-ID: <145011.c1578321794@nixpkgs.nixlore.dev>
In-Reply-To: <145011@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011#issuecomment-1578321794
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this PR still relevant for you? None of the feedback has been addressed yet, do you think should close it?

@drupol: The PR is no longer relevant to me personally, because now I have learned/absorbed this "tribal knowledge". 

> Feel free to close it if you think it should be.

@drupol I don't think it should be closed. I will admit to being a bit verbose in my comments/dialogue, but I don't see any response from @Artturin (or anyone else) since November 1.5y ago. 

I still think and will argue that making the example small enough to only contain python, is a bad thing: I still think it's good/important that a newcomer understands that (1) this syntax can be used in any of multiple `environment.systemPackages` declared in their config. 

And (2) that it's perfectly fine to install more/other packages alongside the `withPackage` package list.
