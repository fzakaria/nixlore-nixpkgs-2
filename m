From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Sun, 23 Apr 2023 14:22:27 +0000
Message-ID: <222981.rc1174590516@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1174590516
X-GitHub-Login: roberth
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

```suggestion
To see everything you can do with file sets, see the [library documentation](#sec-functions-library-fileset).
```

We're already in reference documentation; just an introductory section.
