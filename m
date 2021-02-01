From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: xdg_utils -> xdg-utils
Date: Mon, 01 Feb 2021 07:48:43 +0000
Message-ID: <111519.rc567617712@nixpkgs.nixlore.dev>
In-Reply-To: <111519.patch.9fdcac4b9baa@nixpkgs.nixlore.dev>
References: <111519@nixpkgs.nixlore.dev> <111519.patch.9fdcac4b9baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111519#discussion_r567617712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/emulsion/default.nix b/pkgs/applications/graphics/emulsion/default.nix
> @@ -15,7 +15,7 @@
>  , libxcb
>  , libxkbcommon
>  , wayland
> -, xdg_utils
> +, xdg-utils

Is that input unused?
