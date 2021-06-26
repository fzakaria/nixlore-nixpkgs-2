From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 23:13:23 +0000
Message-ID: <126531.rc659236426@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc659164771@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc659164771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659236426
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -16,6 +16,9 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [ucarp](https://download.pureftpd.org/pub/ucarp/README), an userspace implementation of the Common Address Redundancy Protocol (CARP). Available as [networking.ucarp](options.html#opt-networking.ucarp.enable).
>  
> +- [vikunja](https://vikunja.io), an to-do list app. Available as
> +  [services.vikunja](options.html#opt-services.vikunja.enable).

I think that you're wrong. This are the release notes, not the (module) options. So I need to link to "options.html#...".
