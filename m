From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xplr: init at 0.5.4
Date: Tue, 20 Apr 2021 21:56:07 +0000
Message-ID: <119976.rc617059736@nixpkgs.nixlore.dev>
In-Reply-To: <119976.patch.314da8ce3d23@nixpkgs.nixlore.dev>
References: <119976@nixpkgs.nixlore.dev> <119976.patch.314da8ce3d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119976#discussion_r617059736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31057,4 +31057,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  xplr = callPackage ../applications/misc/xplr {};

Please sort this into a fitting category and sort there alphabetically.
