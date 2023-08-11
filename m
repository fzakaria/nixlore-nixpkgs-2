From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcrq: init at 0.1.0
Date: Fri, 11 Aug 2023 08:05:08 +0000
Message-ID: <248430.rc1291028456@nixpkgs.nixlore.dev>
In-Reply-To: <248430.patch.7fc81cfe48ab@nixpkgs.nixlore.dev>
References: <248430@nixpkgs.nixlore.dev> <248430.patch.7fc81cfe48ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248430#discussion_r1291028456
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lcrq/default.nix b/pkgs/development/libraries/lcrq/default.nix
> @@ -0,0 +1,35 @@
> +{
> +  stdenv,
> +  fetchFromGitea,
> +  lib,
> +  ...

remove this
