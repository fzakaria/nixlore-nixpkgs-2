From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyrebird: init at 1.1.0
Date: Sat, 05 Sep 2020 00:51:26 +0000
Message-ID: <96895.rc483891152@nixpkgs.nixlore.dev>
In-Reply-To: <96895.rc483821964@nixpkgs.nixlore.dev>
References: <96895@nixpkgs.nixlore.dev> <96895.rc483821964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96895#discussion_r483891152
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lyrebird/default.nix b/pkgs/applications/audio/lyrebird/default.nix
> @@ -0,0 +1,63 @@
> +{ python3Packages
> +, lib
> +, fetchFromGitHub
> +, makeWrapper

Fixed.
