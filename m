From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-archive: init at 0.1.14
Date: Sun, 09 Jul 2023 13:18:55 +0000
Message-ID: <242304.rc1257482069@nixpkgs.nixlore.dev>
In-Reply-To: <242304.rc1257393246@nixpkgs.nixlore.dev>
References: <242304@nixpkgs.nixlore.dev> <242304.rc1257393246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242304#discussion_r1257482069
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/fuse-archive/default.nix b/pkgs/tools/filesystems/fuse-archive/default.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, fetchFromGitHub
> +, pkg-config
> +, stdenv
> +, fuse
> +, libarchive
> +}:

Thanks, I've force-pushed this update as well.
