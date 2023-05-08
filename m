From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oelint-adv: init at 3.21.4
Date: Mon, 08 May 2023 14:01:17 +0000
Message-ID: <230566.rc1187485983@nixpkgs.nixlore.dev>
In-Reply-To: <230566.r1416866874@nixpkgs.nixlore.dev>
References: <230566@nixpkgs.nixlore.dev> <230566.r1416866874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230566#discussion_r1187485983
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -68,6 +68,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [imaginary](https://github.com/h2non/imaginary), a microservice for high-level image processing that Nextcloud can use to generate previews. Available as [services.imaginary](#opt-services.imaginary.enable).
>  
> +- [oelint-adv](https://github.com/priv-kweihmann/oelint-adv), a advanced linter for BitBake recipes based on oelint.

This part of the release notes is only for new services, not new packages. As far as I know we don't add new packages to the release notes
