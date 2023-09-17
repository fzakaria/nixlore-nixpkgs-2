From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrpc: init at 3.2.0
Date: Sun, 17 Sep 2023 22:28:57 +0000
Message-ID: <255574.rc1328154142@nixpkgs.nixlore.dev>
In-Reply-To: <255574.rc1328130596@nixpkgs.nixlore.dev>
References: <255574@nixpkgs.nixlore.dev> <255574.rc1328130596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255574#discussion_r1328154142
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrpc/package.nix b/pkgs/by-name/ar/arrpc/package.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, buildNpmPackage
> +, fetchFromGitHub
> +, fetchpatch
> +, runtimeShell
> +, nodejs

Removed
