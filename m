From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: TeX Live to CommonMark
Date: Tue, 01 Dec 2020 05:20:08 +0000
Message-ID: <105270.rc533079332@nixpkgs.nixlore.dev>
In-Reply-To: <105270.patch.52bac64c890a@nixpkgs.nixlore.dev>
References: <105270@nixpkgs.nixlore.dev> <105270.patch.52bac64c890a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105270#discussion_r533079332
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -0,0 +1,131 @@
> +---
> +title: TeX Live
> +---
> +
> +# TeX Live

```suggestion
# TeX Live {#sec-language-texlive}
```
we want to preserve anchors
