From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oelint-adv: init at 3.21.4
Date: Wed, 17 May 2023 14:59:09 +0000
Message-ID: <230566.rc1196659324@nixpkgs.nixlore.dev>
In-Reply-To: <230566.rc1187485983@nixpkgs.nixlore.dev>
References: <230566@nixpkgs.nixlore.dev> <230566.rc1187485983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230566#discussion_r1196659324
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -68,6 +68,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [imaginary](https://github.com/h2non/imaginary), a microservice for high-level image processing that Nextcloud can use to generate previews. Available as [services.imaginary](#opt-services.imaginary.enable).
>  
> +- [oelint-adv](https://github.com/priv-kweihmann/oelint-adv), a advanced linter for BitBake recipes based on oelint.

Well, there are some other tools/packages listed, like [trurl](https://github.com/NixOS/nixpkgs/pull/224526), which was merged not that long ago.

But I will remove if it is preferred, I fine with either way.
