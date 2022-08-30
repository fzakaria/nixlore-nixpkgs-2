From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: specify that `longDescription` should be Markdown
Date: Tue, 30 Aug 2022 15:48:44 +0000
Message-ID: <188805.rc958653273@nixpkgs.nixlore.dev>
In-Reply-To: <188805.rc957759310@nixpkgs.nixlore.dev>
References: <188805@nixpkgs.nixlore.dev> <188805.rc957759310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188805#discussion_r958653273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -80,7 +80,7 @@ Right: `"A library for decoding PNG images"`
>  
>  ### `longDescription` {#var-meta-longDescription}
>  
> -An arbitrarily long description of the package.
> +An arbitrarily long description of the package in [CommonMark](https://commonmark.org) Markdown.

No, no, no, the bikeshed must be blue. Anything else is ridiculous.
