From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add xfce team
Date: Mon, 29 Nov 2021 20:18:00 +0000
Message-ID: <147797.rc758704452@nixpkgs.nixlore.dev>
In-Reply-To: <147797.rc758664293@nixpkgs.nixlore.dev>
References: <147797@nixpkgs.nixlore.dev> <147797.rc758664293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147797#discussion_r758704452
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-xkb-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-xkb-plugin/default.nix
> @@ -32,6 +32,5 @@ mkXfceDerivation {
>  
>    meta = with lib; {
>      description = "Allows you to setup and use multiple keyboard layouts";

The maintainer is already set in `mkXfceDerivation`.
