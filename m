From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giara: 0.3 -> 1.0
Date: Sun, 16 Jan 2022 12:30:30 +0000
Message-ID: <155137.rc785434437@nixpkgs.nixlore.dev>
In-Reply-To: <155137.rc785412313@nixpkgs.nixlore.dev>
References: <155137@nixpkgs.nixlore.dev> <155137.rc785412313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155137#discussion_r785434437
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/giara/default.nix b/pkgs/applications/networking/giara/default.nix
> @@ -6,17 +6,19 @@
>  , ninja
>  , python3
>  , wrapGAppsHook
> -, gtk3
> +, gtk4

Will include this patch. Thanks. I tested and it works.
