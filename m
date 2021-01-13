From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Wed, 13 Jan 2021 16:42:53 +0000
Message-ID: <109235.rc556670274@nixpkgs.nixlore.dev>
In-Reply-To: <109235.patch.82962b76ae57@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev> <109235.patch.82962b76ae57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#discussion_r556670274
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, autoreconfHook
> +{lib, stdenv, fetchurl, autoreconfHook

Can you please undo this?
