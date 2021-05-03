From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: document nixpkgs-fmt rules
Date: Mon, 03 May 2021 15:23:28 +0000
Message-ID: <121306.rc625164573@nixpkgs.nixlore.dev>
In-Reply-To: <121306.patch.312958240344@nixpkgs.nixlore.dev>
References: <121306@nixpkgs.nixlore.dev> <121306.patch.312958240344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121306#discussion_r625164573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -2,12 +2,59 @@
> [...]
> +[ 1 2 3 ]
> +
> +# and
> +
> +{ nixpkgs ? { } }
> +```
> +
> +not

```suggestion
instead of
```
