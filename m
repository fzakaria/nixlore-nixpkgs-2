From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshot-qt: 2.6.1 -> 3.0.0
Date: Wed, 18 Jan 2023 15:01:44 +0000
Message-ID: <211399.rc1073651696@nixpkgs.nixlore.dev>
In-Reply-To: <211399.patch.cf207b25f4be@nixpkgs.nixlore.dev>
References: <211399@nixpkgs.nixlore.dev> <211399.patch.cf207b25f4be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211399#discussion_r1073651696
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/libopenshot.nix b/pkgs/applications/video/openshot-qt/libopenshot.nix
> @@ -20,13 +20,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libopenshot";
> -  version = "0.2.7";
> +  version = "0.3.0";

Put this in a separate commit.
