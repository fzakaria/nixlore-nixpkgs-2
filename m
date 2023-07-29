From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: set default to 0.16
Date: Sat, 29 Jul 2023 14:16:52 +0000
Message-ID: <245704.rc1278305472@nixpkgs.nixlore.dev>
In-Reply-To: <245704.rc1278302865@nixpkgs.nixlore.dev>
References: <245704@nixpkgs.nixlore.dev> <245704.rc1278302865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245704#discussion_r1278305472
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -12,17 +12,14 @@
>  , wayland-scanner
>  , wayland
>  , wayland-protocols
> -, wlroots_0_16
> +, wlroots

I will do this later for my own expressions.
