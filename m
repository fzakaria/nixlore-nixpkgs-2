From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostwriter: 2.1.5 -> 2.2.0
Date: Wed, 28 Sep 2022 08:41:30 +0000
Message-ID: <191168.rc982119166@nixpkgs.nixlore.dev>
In-Reply-To: <191168.rc981913948@nixpkgs.nixlore.dev>
References: <191168@nixpkgs.nixlore.dev> <191168.rc981913948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191168#discussion_r982119166
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ghostwriter/default.nix b/pkgs/applications/editors/ghostwriter/default.nix
> @@ -14,13 +14,13 @@
>  
>  mkDerivation rec {
>    pname = "ghostwriter";
> -  version = "2.1.5";
> +  version = "2.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "wereturtle";

Good catch, I added that.
