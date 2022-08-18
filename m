From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libportal: update patches
Date: Thu, 18 Aug 2022 10:12:52 +0000
Message-ID: <187057.rc948943804@nixpkgs.nixlore.dev>
In-Reply-To: <187057.rc948832442@nixpkgs.nixlore.dev>
References: <187057@nixpkgs.nixlore.dev> <187057.rc948832442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187057#discussion_r948943804
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libportal/default.nix b/pkgs/development/libraries/libportal/default.nix
> @@ -30,11 +30,12 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-wDDE43UC6FBgPYLS+WWExeheURCH/3fCKu5oJg7GM+A=";
>    };
>  
> +  # TODO: remove on next release

Done.
