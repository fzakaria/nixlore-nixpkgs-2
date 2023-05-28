From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] NixOS Module: Emptty Display Manager
Date: Sun, 28 May 2023 19:09:53 +0000
Message-ID: <224378.rc1208629079@nixpkgs.nixlore.dev>
In-Reply-To: <224378.rc1205565233@nixpkgs.nixlore.dev>
References: <224378@nixpkgs.nixlore.dev> <224378.rc1205565233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224378#discussion_r1208629079
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -80,6 +80,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [imaginary](https://github.com/h2non/imaginary), a microservice for high-level image processing that Nextcloud can use to generate previews. Available as [services.imaginary](#opt-services.imaginary.enable).
>  
> +- [emptty](https://github.com/tvrzna/emptty), a dead-simple CLI display manager. Available as [services.xserver.displayManager.emptty](#options.html#ept-services.xserver.displayManager.emptty.enable)

@RaitoBezarius check most recent commit- that should be right.
