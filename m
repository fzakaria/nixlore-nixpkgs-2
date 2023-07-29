From: "yoav-lavi" <yoav-lavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commit-mono: init at 1.132
Date: Sat, 29 Jul 2023 17:54:54 +0000
Message-ID: <246078.rc1278352024@nixpkgs.nixlore.dev>
In-Reply-To: <246078.rc1278351949@nixpkgs.nixlore.dev>
References: <246078@nixpkgs.nixlore.dev> <246078.rc1278351949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246078#discussion_r1278352024
X-GitHub-Login: yoav-lavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/commit-mono/default.nix b/pkgs/data/fonts/commit-mono/default.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:

Committing this as well
