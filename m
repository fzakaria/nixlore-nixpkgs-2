From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda.section.md: Fix header and enumeration
Date: Wed, 16 Sep 2020 09:46:12 +0000
Message-ID: <98084.rc489308353@nixpkgs.nixlore.dev>
In-Reply-To: <98084.patch.87cab901a332@nixpkgs.nixlore.dev>
References: <98084@nixpkgs.nixlore.dev> <98084.patch.87cab901a332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98084#discussion_r489308353
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -79,6 +82,8 @@ This can be overridden.
>  
>  By default, agda sources are files ending on  `.agda`, or literate agda files ending on `.lagda`, `.lagda.tex`, `.lagda.org`, `.lagda.md`, `.lagda.rst`. The list of recognised agda source extensions can be extended by setting the `extraExtensions` config variable.
>  
> +## Adding Agda packages to `nixpkgs`

```suggestion
## Adding Agda packages to Nixpkgs
```
Think it looks a bit weird having nixpkgs in code here
