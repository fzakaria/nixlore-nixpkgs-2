From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/python: Add CPython update schedule
Date: Thu, 09 Dec 2021 20:32:26 +0000
Message-ID: <149919.rc766133224@nixpkgs.nixlore.dev>
In-Reply-To: <149919.patch.3709e8aaf2ee@nixpkgs.nixlore.dev>
References: <149919@nixpkgs.nixlore.dev> <149919.patch.3709e8aaf2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149919#discussion_r766133224
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1632,3 +1632,25 @@ would be:
> [...]
> +between python interpreters the schedule below will be used:
> +
> +| When | Event |
> +| --- | --- |
> +| After YY.11 Release | Bump CPython package set window. The latest and previous latest stable should now be built. |
> +| After YY.05 Release | Bump default CPython interpreter to latest stable. |
> +
> +In practice, this means that python community will have had a stable interpreter

```suggestion
In practice, this means that the Python community will have had a stable interpreter
```
