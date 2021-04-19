From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions to remove a package
Date: Mon, 19 Apr 2021 03:06:03 +0000
Message-ID: <116475.rc615516389@nixpkgs.nixlore.dev>
In-Reply-To: <116475.patch.c0b5d5bb9e85@nixpkgs.nixlore.dev>
References: <116475@nixpkgs.nixlore.dev> <116475.patch.c0b5d5bb9e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116475#discussion_r615516389
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -82,6 +82,52 @@ If a security fix applies to both master and a stable release then, similar to r
> [...]
>  
> +## Deprecating/removing packages {#submitting-changes-deprecating-packages}
> +
> +There is currently no policy when to remove a package.
> +
> +It should always be attempted to find a new maintainer or fix smaller issues first.
> +
> +### Steps to remove a package from nixpkgs

```suggestion
### Steps to remove a package from Nixpkgs
```
