From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica 2.10.0 -> 2.10.1
Date: Fri, 04 Feb 2022 12:04:01 +0000
Message-ID: <158099.rc799407355@nixpkgs.nixlore.dev>
In-Reply-To: <158099.patch.d1ec33e8a803@nixpkgs.nixlore.dev>
References: <158099@nixpkgs.nixlore.dev> <158099.patch.d1ec33e8a803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158099#discussion_r799407355
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jameica/default.nix b/pkgs/applications/office/jameica/default.nix
> @@ -70,6 +70,6 @@ stdenv.mkDerivation rec {
>      '';
>      license = licenses.gpl2Plus;
>      platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
> -    maintainers = with maintainers; [ flokli ];
> +    maintainers = with maintainers; [ flokli r3dl3g ];

Thanks!
