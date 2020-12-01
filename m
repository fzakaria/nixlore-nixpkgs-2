From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.0.1
Date: Tue, 01 Dec 2020 01:15:16 +0000
Message-ID: <105520.rc533008620@nixpkgs.nixlore.dev>
In-Reply-To: <105520.rc532994783@nixpkgs.nixlore.dev>
References: <105520@nixpkgs.nixlore.dev> <105520.rc532994783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105520#discussion_r533008620
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcork/default.nix b/pkgs/development/libraries/libcork/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv
> +, fetchFromGitHub
> +, cmake
> +, lib
> +, pkgconfig

Addressed in following comment.
