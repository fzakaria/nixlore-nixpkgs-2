From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyro-ppl: fix build, unmark as broken
Date: Thu, 19 Nov 2020 18:39:07 +0000
Message-ID: <104269.rc527113308@nixpkgs.nixlore.dev>
In-Reply-To: <104269.rc527043394@nixpkgs.nixlore.dev>
References: <104269@nixpkgs.nixlore.dev> <104269.rc527043394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104269#discussion_r527113308
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-api/default.nix b/pkgs/development/python-modules/pyro-api/default.nix
> @@ -0,0 +1,22 @@
> +{ buildPythonPackage, fetchPypi, lib }:

done
