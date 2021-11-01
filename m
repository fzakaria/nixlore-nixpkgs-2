From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spigot: 20200901 -> 20210527
Date: Mon, 01 Nov 2021 10:31:21 +0000
Message-ID: <143465.rc740110849@nixpkgs.nixlore.dev>
In-Reply-To: <143465.patch.7a70ac086c1f@nixpkgs.nixlore.dev>
References: <143465@nixpkgs.nixlore.dev> <143465.patch.7a70ac086c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143465#discussion_r740110849
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
> @@ -11,11 +11,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "spigot";
> -  version = "20200901";
> +  version = "20210527";
>    src = fetchgit {
>      url = "https://git.tartarus.org/simon/spigot.git";
>      rev = "9910e5bdc203bae6b7bbe1ed4a93f13755c1cae";

rev not updated.
