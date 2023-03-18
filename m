From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: assorted KDE-related updates and cleanups
Date: Sat, 18 Mar 2023 16:59:32 +0000
Message-ID: <221839.rc1141057776@nixpkgs.nixlore.dev>
In-Reply-To: <221839.rc1141056819@nixpkgs.nixlore.dev>
References: <221839@nixpkgs.nixlore.dev> <221839.rc1141056819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221839#discussion_r1141057776
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kirigami-addons/default.nix b/pkgs/development/libraries/kirigami-addons/default.nix
> @@ -12,14 +12,14 @@
>  
>  mkDerivation rec {
>    pname = "kirigami-addons";
> -  version = "0.6";
> +  version = "0.7.2";

I've tested neochat and tokodon and they seem to work fine.
