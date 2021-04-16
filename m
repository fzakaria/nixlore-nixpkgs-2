From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycomfoconnect: init at 0.4
Date: Fri, 16 Apr 2021 13:53:04 +0000
Message-ID: <119126.rc614855636@nixpkgs.nixlore.dev>
In-Reply-To: <119126.rc611199763@nixpkgs.nixlore.dev>
References: <119126@nixpkgs.nixlore.dev> <119126.rc611199763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119126#discussion_r614855636
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycomfoconnect/default.nix b/pkgs/development/python-modules/pycomfoconnect/default.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, protobuf
> +, pytestCheckHook

@fabaff?
