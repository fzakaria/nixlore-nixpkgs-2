From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Wed, 31 Aug 2022 13:37:35 +0000
Message-ID: <188280.rc959597868@nixpkgs.nixlore.dev>
In-Reply-To: <188280.rc958621595@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev> <188280.rc958621595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#discussion_r959597868
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
> @@ -29,5 +49,4 @@ buildPythonPackage rec {
>      description = "OpenAPI (fka Swagger) spec renderer for Sphinx";
>      license = licenses.bsd0;

https://github.com/NixOS/nixpkgs/pull/189112
