From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add `result` to .gitignore
Date: Thu, 23 Feb 2023 17:39:07 +0000
Message-ID: <217865.rc1116035446@nixpkgs.nixlore.dev>
In-Reply-To: <217865.patch.07ee3496ca81@nixpkgs.nixlore.dev>
References: <217865@nixpkgs.nixlore.dev> <217865.patch.07ee3496ca81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217865#discussion_r1116035446
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/.gitignore b/doc/.gitignore
> @@ -6,3 +6,4 @@ functions/library/locations.xml
>  highlightjs
>  manual-full.xml
>  out
> +result

```suggestion
result
result-*
```
