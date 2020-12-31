From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mopidy-scrobbler: init at 2.0.1
Date: Thu, 31 Dec 2020 01:36:44 +0000
Message-ID: <107993.rc550372951@nixpkgs.nixlore.dev>
In-Reply-To: <107993.patch.c3920418a566@nixpkgs.nixlore.dev>
References: <107993@nixpkgs.nixlore.dev> <107993.patch.c3920418a566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107993#discussion_r550372951
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22918,7 +22918,8 @@ in
>      mopidy-spotify
>      mopidy-spotify-tunigo
>      mopidy-tunein
> -    mopidy-youtube;
> +    mopidy-youtube
> +    mopidy-scrobbler;

This list is sorted. Keep it sorted
