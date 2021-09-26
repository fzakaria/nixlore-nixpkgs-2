From: "Creator54" <Creator54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydeck: init at 0.7.0
Date: Sun, 26 Sep 2021 21:23:11 +0000
Message-ID: <139542.rc716263858@nixpkgs.nixlore.dev>
In-Reply-To: <139542.rc716261677@nixpkgs.nixlore.dev>
References: <139542@nixpkgs.nixlore.dev> <139542.rc716261677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139542#discussion_r716263858
X-GitHub-Login: Creator54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi, ipykernel, ipywidgets }:
> +
> +buildPythonPackage rec {
> +  pname = "pydeck";
> +  version = "0.7.0";
> +

done.
