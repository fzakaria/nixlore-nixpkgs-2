From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Thu, 05 Oct 2023 22:00:39 +0000
Message-ID: <258328.rc1348031299@nixpkgs.nixlore.dev>
In-Reply-To: <258328.rc1346281192@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev> <258328.rc1346281192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1348031299
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/composable_kernel/default.nix b/pkgs/development/rocm-modules/5/composable_kernel/default.nix
> @@ -15,7 +15,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "composable_kernel";
> -  version = "unstable-2023-01-16";
> +  version = "unstable-2023-09-29";

Changed in recent commit.
