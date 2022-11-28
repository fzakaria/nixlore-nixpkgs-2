From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc/rl-2211: cleanup
Date: Mon, 28 Nov 2022 13:12:54 +0000
Message-ID: <203391.rc1033525659@nixpkgs.nixlore.dev>
In-Reply-To: <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
References: <203391@nixpkgs.nixlore.dev> <203391.patch.07fe1b987bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203391#discussion_r1033525659
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -1,14 +1,55 @@
> [...]
> +In addition to numerous new and upgraded packages, this release includes the following highlights:
>  
>  - GNOME has been upgraded to 43. Please take a look at their [Release
>    Notes](https://release.gnome.org/43/) for details.
>  
> +- KDE Plasma has been upgraded to 5.25 and 5.26.
> +    - https://kde.org/announcements/plasma/5/5.25.0/
> +    - https://kde.org/announcements/plasma/5/5.26.0/

We should probably only mention the latest version here. cc @K900
