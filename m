From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm-sensors: rename from lm_sensors to match the package's name
Date: Sun, 17 Apr 2022 03:02:48 +0000
Message-ID: <168998.rc851695359@nixpkgs.nixlore.dev>
In-Reply-To: <168998.patch.80a2b36c1918@nixpkgs.nixlore.dev>
References: <168998@nixpkgs.nixlore.dev> <168998.patch.80a2b36c1918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168998#discussion_r851695359
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lm-sensors/default.nix b/pkgs/os-specific/linux/lm-sensors/default.nix
> @@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with lib; {
> -    homepage = "https://hwmon.wiki.kernel.org/lm_sensors";
> +    homepage = "https://hwmon.wiki.kernel.org/lm-sensors";

404
