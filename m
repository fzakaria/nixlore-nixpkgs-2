From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glasstty-ttf: init at 2018-08-07
Date: Sun, 25 Sep 2022 00:20:49 +0000
Message-ID: <192787.rc979334084@nixpkgs.nixlore.dev>
In-Reply-To: <192787.rc979331543@nixpkgs.nixlore.dev>
References: <192787@nixpkgs.nixlore.dev> <192787.rc979331543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192787#discussion_r979334084
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/glasstty-ttf/default.nix b/pkgs/data/fonts/glasstty-ttf/default.nix
> @@ -0,0 +1,18 @@
> +{ runCommand, fetchurl, lib }:
> +runCommand "glasstty-ttf" {

https://github.com/NixOS/nixpkgs/pull/192787#discussion_r979274422
