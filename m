From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waydroid: 1.3.3 -> 1.3.4
Date: Fri, 06 Jan 2023 14:20:24 +0000
Message-ID: <206833.rc1063471403@nixpkgs.nixlore.dev>
In-Reply-To: <206833.rc1060783213@nixpkgs.nixlore.dev>
References: <206833@nixpkgs.nixlore.dev> <206833.rc1060783213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206833#discussion_r1063471403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
> @@ -2,6 +2,7 @@
>  , lib
>  , fetchFromGitHub
>  , python3Packages
> +, bash

already did a PR to remove that
