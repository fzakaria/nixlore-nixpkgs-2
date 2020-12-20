From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xed: init at 12.0.1
Date: Sun, 20 Dec 2020 22:40:11 +0000
Message-ID: <107273.rc546446615@nixpkgs.nixlore.dev>
In-Reply-To: <107273.patch.84c9c2ae5437@nixpkgs.nixlore.dev>
References: <107273@nixpkgs.nixlore.dev> <107273.patch.84c9c2ae5437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107273#discussion_r546446615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28971,4 +28971,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  xed = callPackage ../development/libraries/xed {};

Please sort this into a fitting category and sort there alphabetically.
