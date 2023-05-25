From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] NixOS Module: Emptty Display Manager
Date: Thu, 25 May 2023 13:59:38 +0000
Message-ID: <224378.rc1205565233@nixpkgs.nixlore.dev>
In-Reply-To: <224378.patch.0d188d90a25f@nixpkgs.nixlore.dev>
References: <224378@nixpkgs.nixlore.dev> <224378.patch.0d188d90a25f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224378#discussion_r1205565233
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -80,6 +80,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [imaginary](https://github.com/h2non/imaginary), a microservice for high-level image processing that Nextcloud can use to generate previews. Available as [services.imaginary](#opt-services.imaginary.enable).
>  
> +- [emptty](https://github.com/tvrzna/emptty), a dead-simple CLI display manager. Available as [services.xserver.displayManager.emptty](#options.html#ept-services.xserver.displayManager.emptty.enable)

No this should go in 23.11
