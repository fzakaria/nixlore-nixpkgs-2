From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mamba: init at 1.3
Date: Fri, 07 Aug 2020 08:41:02 +0000
Message-ID: <94615.rc466905074@nixpkgs.nixlore.dev>
In-Reply-To: <94615.rc466596596@nixpkgs.nixlore.dev>
References: <94615@nixpkgs.nixlore.dev> <94615.rc466596596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94615#discussion_r466905074
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mamba/default.nix b/pkgs/applications/audio/mamba/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, xorg, cairo, libjack2, pcre, libXdmcp, libsigcxx, liblo, pkgconfig }:

All done, thanks for the feedback!
