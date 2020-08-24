From: "gomain" <gomain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spago: cli completion
Date: Mon, 24 Aug 2020 17:51:14 +0000
Message-ID: <95326.c679274374@nixpkgs.nixlore.dev>
In-Reply-To: <95326@nixpkgs.nixlore.dev>
References: <95326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95326#issuecomment-679274374
X-GitHub-Login: gomain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gomain Could you instead see if `haskell.lib.generateOptparseApplicativeCompletion` could be used here? I think it works for most Haskell executables that are using optparse-applicative.

@cdepillabout Thanks for the tip.

> Also, in the future, please make sure to ping the maintainers of a package when you send a PR you want merged in.

Sure. 

Spago currently fails to build in master. This branch is forked off nixpkgs-unstable.
