From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.cpu: unstable-2020-07-25 -> unstable-2021-12-15
Date: Tue, 08 Feb 2022 14:49:15 +0000
Message-ID: <158531.rc801714554@nixpkgs.nixlore.dev>
In-Reply-To: <158531.patch.33a0ea3a3bde@nixpkgs.nixlore.dev>
References: <158531@nixpkgs.nixlore.dev> <158531.patch.33a0ea3a3bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158531#discussion_r801714554
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -132,12 +132,12 @@ in rec {
> [...]
> -    version = "unstable-2020-07-25";
> +    version = "unstable-2021-12-15";
>      src = fetchFromGitHub {
>        owner = "tmux-plugins";
>        repo = "tmux-cpu";
> -      rev = "20120a38ade17057441482b43eb5390e6ea2c1c1";
> -      sha256 = "1gdz2awyd9icvyiw2p40gwymh6ngjhb9mkiv63ix53snp9ii794i";
> +      rev = "9eb3dba66672c5b43065e144cc3a1031f77ad67e";

https://github.com/tmux-plugins/tmux-cpu/commit/9eb3dba66672c5b43065e144cc3a1031f77ad67e
