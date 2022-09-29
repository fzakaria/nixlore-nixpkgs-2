From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: 1.7.10 -> 1.8.0
Date: Thu, 29 Sep 2022 19:35:43 +0000
Message-ID: <193564.rc983950138@nixpkgs.nixlore.dev>
In-Reply-To: <193564.patch.607e7b782dc5@nixpkgs.nixlore.dev>
References: <193564@nixpkgs.nixlore.dev> <193564.patch.607e7b782dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193564#discussion_r983950138
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kotlin/native.nix b/pkgs/development/compilers/kotlin/native.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>      getHash = arch: {
>        "macos-aarch64" = "sha256-wCvld/VBpcc+GvdVNABu6m4Jz2ezqIbzI9rm8EBryz4=";
>        "macos-x86_64" = "sha256-TpRwwl4Mazt56GpZx+yk15xaKMpRXoDbk1BFNbIzKgA=";
> -      "linux-x86_64" = "sha256-uHQ3Poc4G5TGo4UXjqlZSltM/rL7rivYnTy4TJa8O5Y=";
> +      "linux-x86_64" = "sha256-ZawKcfv/AW1Dh5VnaKSbZo5s2jFulq2xFt5c8RafVic=";

Lacking other hash updates
