From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Gnome 3.38.4 updates
Date: Fri, 12 Mar 2021 23:23:35 +0000
Message-ID: <116050.rc593504227@nixpkgs.nixlore.dev>
In-Reply-To: <116050.rc593492385@nixpkgs.nixlore.dev>
References: <116050@nixpkgs.nixlore.dev> <116050.rc593492385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116050#discussion_r593504227
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/dconf-editor/default.nix b/pkgs/desktops/gnome-3/core/dconf-editor/default.nix
> @@ -3,13 +3,13 @@
>  
>  let
>    pname = "dconf-editor";

Cleaned all this up. I've been avoiding doing cleanup, since I was told in a PR review it's wrong to do together with updates :woman_shrugging:
