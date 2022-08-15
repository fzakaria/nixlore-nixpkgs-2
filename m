From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crosvm: 103.3 -> 104.0
Date: Mon, 15 Aug 2022 15:17:45 +0000
Message-ID: <185981.rc945862877@nixpkgs.nixlore.dev>
In-Reply-To: <185981.patch.b7731c3997d1@nixpkgs.nixlore.dev>
References: <185981@nixpkgs.nixlore.dev> <185981.patch.b7731c3997d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185981#discussion_r945862877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
> @@ -62,3 +74,4 @@ rustPlatform.buildRustPackage rec {
>      platforms = [ "aarch64-linux" "x86_64-linux" ];
>    };
>  }
> +

one final new line to much
