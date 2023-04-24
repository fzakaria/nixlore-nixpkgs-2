From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Mon, 24 Apr 2023 16:25:16 +0000
Message-ID: <222981.rc1175527580@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1174590516@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1174590516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1175527580
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,130 @@
> [...]
> +        ])
> +      );
> +
> +  sourceRoot = ./.;
> +}
> +```
> +
> +To see everything you can do with file sets, check out the [reference documentation](#sec-functions-library-fileset).

I wrote this in a tutorial-style, with the expectation that it would be moved to (or just rendered at) nix.dev at some point (that's where the doc team is moving tutorial docs towards).
