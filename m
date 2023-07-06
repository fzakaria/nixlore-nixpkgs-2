From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc syntax section into chapter, link from nixos manual
Date: Thu, 06 Jul 2023 11:48:52 +0000
Message-ID: <241871.rc1254325432@nixpkgs.nixlore.dev>
In-Reply-To: <241871@nixpkgs.nixlore.dev>
References: <241871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241871#discussion_r1254325432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing.md b/doc/contributing.md
> @@ -7,4 +7,5 @@ contributing/submitting-changes.chapter.md
>  contributing/vulnerability-roundup.chapter.md
>  contributing/reviewing-contributions.chapter.md
>  contributing/contributing-to-documentation.chapter.md
> +contributing/documentation-syntax.chapter.md

I do not see much of a point moving it outside of `contributing-to-documentation` chapter. IMO, it makes sense for it to belong to that section.

If you do not like “Contributing to *this* documentation” heading, you could change it to “Contributing to Nixpkgs documentation”. But I do not think the chapter being named like that somehow denies it from also documenting the NixOS manual syntax.
