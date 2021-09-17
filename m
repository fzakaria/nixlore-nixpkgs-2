From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: move --enable-deterministic-archives flag into GNU wrapper
Date: Fri, 17 Sep 2021 18:39:19 +0000
Message-ID: <138289.c922003341@nixpkgs.nixlore.dev>
In-Reply-To: <138289@nixpkgs.nixlore.dev>
References: <138289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138289#issuecomment-922003341
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TODO can we get rid of this NIX_LDFLAGS hack altogether?

Where is that?

> We can at the moment, but that whole system is being reworked in #132343, so I'd rather not touch anything while that's ongoing.

I am not sure when I'll finish that (as much as I like it!) so without knowing the details, if there is some hack to get rid of now easily, by all means do so.
