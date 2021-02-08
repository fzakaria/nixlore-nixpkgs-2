From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mat2: Init at 0.12.0
Date: Mon, 08 Feb 2021 19:33:34 +0000
Message-ID: <112413.rc572314336@nixpkgs.nixlore.dev>
In-Reply-To: <112413.patch.72c6efc13ebc@nixpkgs.nixlore.dev>
References: <112413@nixpkgs.nixlore.dev> <112413.patch.72c6efc13ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112413#discussion_r572314336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29913,4 +29913,6 @@ in
>    lc3tools = callPackage ../development/tools/lc3tools {};
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  mat2 = callPackage ../tools/misc/mat2 {};

Please sort this into a fitting category and sort there alphabetically.
