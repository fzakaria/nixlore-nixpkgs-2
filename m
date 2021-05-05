From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altair-graphql-client: init at version 4.0.2
Date: Wed, 05 May 2021 21:13:49 +0000
Message-ID: <121824.rc626901024@nixpkgs.nixlore.dev>
In-Reply-To: <121824.patch.b02f31d32487@nixpkgs.nixlore.dev>
References: <121824@nixpkgs.nixlore.dev> <121824.patch.b02f31d32487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121824#discussion_r626901024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31290,4 +31290,6 @@ in
>    xcolor = callPackage ../tools/graphics/xcolor { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  altair = callPackage ../development/tools/altair-graphql-client { };

Please sort this into a fitting category and sort there alphabetically.
