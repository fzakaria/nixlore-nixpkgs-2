From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Convert builders/images/* to markdown
Date: Thu, 22 Apr 2021 21:16:44 +0000
Message-ID: <120231.rc618744066@nixpkgs.nixlore.dev>
In-Reply-To: <120231.patch.228276fbd017@nixpkgs.nixlore.dev>
References: <120231@nixpkgs.nixlore.dev> <120231.patch.228276fbd017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120231#discussion_r618744066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/appimagetools.section.md b/doc/builders/images/appimagetools.section.md
> @@ -0,0 +1,72 @@
> [...]
> +
> +Note how the type 1 AppImage is described as an `ISO 9660 CD-ROM filesystem`, and the type 2 AppImage is not.
> +
> +## Wrapping {#ssec-pkgs-appimageTools-wrapping}
> +
> +Depending on the type of AppImage you're wrapping, you'll have to use `wrapType1` or `wrapType2`.
> +
> +```{=docbook}

Can you convert this, too?
