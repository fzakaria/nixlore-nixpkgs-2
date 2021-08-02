From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libmbim: 1.24.8 -> 1.26.0
Date: Mon, 02 Aug 2021 19:47:05 +0000
Message-ID: <132447.rc681227550@nixpkgs.nixlore.dev>
In-Reply-To: <132447.rc681226924@nixpkgs.nixlore.dev>
References: <132447@nixpkgs.nixlore.dev> <132447.rc681226924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132447#discussion_r681227550
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmbim/default.nix b/pkgs/development/libraries/libmbim/default.nix
> @@ -11,11 +12,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://www.freedesktop.org/software/libmbim/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-AlkHNhY//xDlcyGR/MwbmSCWlhbdxZYToAMFKhFqPCU=";
> +    sha256 = "1kqkx139z62w391bz6lwmcjg7v12jxlcm7hj88222xrcn8k0j7qy";
>    };
>  
>    outputs = [ "out" "dev" "man" ];

Yeah, I'd like to wait.
