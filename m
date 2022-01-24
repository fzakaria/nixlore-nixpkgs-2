From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blop-plugins: init at 0.2.8
Date: Mon, 24 Jan 2022 15:51:29 +0000
Message-ID: <152820.rc790879176@nixpkgs.nixlore.dev>
In-Reply-To: <152820.rc789324674@nixpkgs.nixlore.dev>
References: <152820@nixpkgs.nixlore.dev> <152820.rc789324674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152820#discussion_r790879176
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/blop-plugins/default.nix b/pkgs/applications/audio/blop-plugins/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchurl, ladspa-sdk, pkgs, ... }:

Hi, thanks for the review.. I'll change this!
