From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsons: init at 1.6.3
Date: Sun, 04 Sep 2022 13:59:23 +0000
Message-ID: <189651.rc962319024@nixpkgs.nixlore.dev>
In-Reply-To: <189651.rc962310517@nixpkgs.nixlore.dev>
References: <189651@nixpkgs.nixlore.dev> <189651.rc962310517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189651#discussion_r962319024
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsons/default.nix b/pkgs/development/python-modules/jsons/default.nix
> @@ -0,0 +1,51 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, isPy36
> +, attrs
> +, dataclasses

removed
