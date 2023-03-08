From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Wed, 08 Mar 2023 11:29:40 +0000
Message-ID: <203433.rc1129289993@nixpkgs.nixlore.dev>
In-Reply-To: <203433.r1330485864@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.r1330485864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1129289993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -231,6 +231,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - Enabling global redirect in `services.nginx.virtualHosts` now allows one to add exceptions with the `locations` option.
>  
> +- A new option `defaultMimeTypes` has been added to `services.nginx` and default mime-types have been replaced by an updated version from the `media-types` package

The first part happened in another PR but the changelog entry was not added there.
