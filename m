From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: 22.05.0 -> 22.07.0
Date: Tue, 19 Jul 2022 08:06:46 +0000
Message-ID: <181223.rc924190121@nixpkgs.nixlore.dev>
In-Reply-To: <181223.patch.3e10c3cfa7a5@nixpkgs.nixlore.dev>
References: <181223@nixpkgs.nixlore.dev> <181223.patch.3e10c3cfa7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181223#discussion_r924190121
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/sources.nix b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
> @@ -87,6 +87,17 @@ let
>        x86hash   = "f2dc1fd64e5314b62ba87f384958c2bbd48b06b55bed10345cddb05fdc8cffa1";
>        x64suffix = "16";
>        x86suffix = "16";
> +      homepage  = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux/workspace-app-for-linux-2205.html";

404. Correct URL is https://www.citrix.com/downloads/workspace-app/legacy-workspace-app-for-linux/workspace-app-for-linux-latest2.html
