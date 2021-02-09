From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseq2json: init at 2018-04-28
Date: Tue, 09 Feb 2021 10:51:01 +0000
Message-ID: <112416.rc572784019@nixpkgs.nixlore.dev>
In-Reply-To: <112416.patch.fbc669e12f62@nixpkgs.nixlore.dev>
References: <112416@nixpkgs.nixlore.dev> <112416.patch.fbc669e12f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112416#discussion_r572784019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29890,4 +29890,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  aseq2json = callPackage ../os-specific/linux/aseq2json {};

Please sort this into a fitting category and sort there alphabetically.
