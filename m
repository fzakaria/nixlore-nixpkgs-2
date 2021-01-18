From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [REVIEW] codefresh: init at 0.74.8
Date: Mon, 18 Jan 2021 00:12:42 +0000
Message-ID: <105183.rc559261423@nixpkgs.nixlore.dev>
In-Reply-To: <105183.r570111381@nixpkgs.nixlore.dev>
References: <105183@nixpkgs.nixlore.dev> <105183.r570111381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105183#discussion_r559261423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -1,6 +1,6 @@
>  # This file originates from node2nix
>  
> -{stdenv, nodejs, python2, util-linux, libtool, runCommand, writeTextFile}:
> +{stdenv, nodejs, python2, utillinux, libtool, runCommand, writeTextFile}:

Please revert this.
