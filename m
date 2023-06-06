From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.11 -> 1.1.12
Date: Tue, 06 Jun 2023 11:21:04 +0000
Message-ID: <236067.rc1219450386@nixpkgs.nixlore.dev>
In-Reply-To: <236067.rc1218498288@nixpkgs.nixlore.dev>
References: <236067@nixpkgs.nixlore.dev> <236067.rc1218498288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236067#discussion_r1219450386
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/egl-wayland/default.nix b/pkgs/development/libraries/egl-wayland/default.nix
> @@ -16,26 +16,17 @@
> [...]
>    outputs = [ "out" "dev" ];
>  
>    src = fetchFromGitHub {
>      owner = "Nvidia";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-xb0d8spr4GoGZl/8C8BoPMPN7PAlzuQV11tEJbOQQ4U=";
> +    sha256 = "sha256-KxlUuoj2HJhkqkIX+Pic/0+36g/N3qfAAlnvYO2Y6uQ=";

Done
