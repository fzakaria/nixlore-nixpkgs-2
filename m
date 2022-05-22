From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yutto: init at 2.0.0b13
Date: Sun, 22 May 2022 15:07:12 +0000
Message-ID: <173134.rc878882636@nixpkgs.nixlore.dev>
In-Reply-To: <173134.rc878875941@nixpkgs.nixlore.dev>
References: <173134@nixpkgs.nixlore.dev> <173134.rc878875941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173134#discussion_r878882636
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biliass/default.nix b/pkgs/development/python-modules/biliass/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pythonOlder
> +, protobuf
> +}:
> +
> +buildPythonPackage rec {

Done.
