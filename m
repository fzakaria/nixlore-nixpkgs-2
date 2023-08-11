From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpasn1: init at 20230207.0.0
Date: Fri, 11 Aug 2023 20:22:06 +0000
Message-ID: <248522.rc1291744145@nixpkgs.nixlore.dev>
In-Reply-To: <248522.patch.090ac7923541@nixpkgs.nixlore.dev>
References: <248522@nixpkgs.nixlore.dev> <248522.patch.090ac7923541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248522#discussion_r1291744145
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dumpasn1/default.nix b/pkgs/tools/security/dumpasn1/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +,

Remove this line.
