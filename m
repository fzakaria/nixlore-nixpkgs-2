From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmbootstrap: init at 1.30.0
Date: Thu, 08 Apr 2021 17:46:50 +0000
Message-ID: <118444.rc609949916@nixpkgs.nixlore.dev>
In-Reply-To: <118444.rc606758417@nixpkgs.nixlore.dev>
References: <118444@nixpkgs.nixlore.dev> <118444.rc606758417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118444#discussion_r609949916
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, git, openssl, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {

Done
