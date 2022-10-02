From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sun, 02 Oct 2022 12:32:47 +0000
Message-ID: <191171.c1264632969@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1264632969
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Going back and reverting this change is not an option.
> 
> Yes it is, it is precisely an option. One with a default value that we can flip.

I’ve done it in https://github.com/NixOS/nixpkgs/pull/194058 which I strongly suggest we apply until further testing is in place.
