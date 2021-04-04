From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joycond: init at unstable-2021-03-27
Date: Sun, 04 Apr 2021 16:17:18 +0000
Message-ID: <107099.rc606822623@nixpkgs.nixlore.dev>
In-Reply-To: <107099.rc606822174@nixpkgs.nixlore.dev>
References: <107099@nixpkgs.nixlore.dev> <107099.rc606822174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107099#discussion_r606822623
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/joycond/default.nix b/pkgs/os-specific/linux/joycond/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, pkgconfig, libevdev, udev }:

Done, thanks!
