From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch, opensnitch-ui: 1.3.6 > 1.4.3
Date: Tue, 14 Dec 2021 20:39:58 +0000
Message-ID: <148612.rc769027660@nixpkgs.nixlore.dev>
In-Reply-To: <148612.rc768980977@nixpkgs.nixlore.dev>
References: <148612@nixpkgs.nixlore.dev> <148612.rc768980977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148612#discussion_r769027660
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/ui.nix b/pkgs/tools/networking/opensnitch/ui.nix
> @@ -6,16 +6,19 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "opensnitch-ui";
> -  version = "1.3.6";
> +  version = "1.4.2";

Fixed :)
