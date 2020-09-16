From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Wed, 16 Sep 2020 01:21:54 +0000
Message-ID: <98030.rc489105760@nixpkgs.nixlore.dev>
In-Reply-To: <98030.rc488729363@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.rc488729363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r489105760
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchurl, cmake, alsaLib, libX11, libXi, libXcursor, libXrandr, libXinerama, mesa, libGLU, glfw }:

Ok will update.
