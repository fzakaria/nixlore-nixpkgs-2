From: "cixel" <cixel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.cpu: unstable-2020-04-05 -> unstable-2020-07-25
Date: Tue, 28 Jul 2020 17:12:12 +0000
Message-ID: <94089.rc461740541@nixpkgs.nixlore.dev>
In-Reply-To: <94089.rc461737724@nixpkgs.nixlore.dev>
References: <94089@nixpkgs.nixlore.dev> <94089.rc461737724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94089#discussion_r461740541
X-GitHub-Login: cixel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -89,12 +89,12 @@ in rec {
>  
>    cpu = mkDerivation {
>      pluginName = "cpu";
> -    version = "unstable-2020-04-05";
> +    version = "unstable-2020-07-25";

Fixed
