From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.packageurl-python: init at 0.9.4
Date: Tue, 16 Mar 2021 22:38:14 +0000
Message-ID: <116325.rc595588196@nixpkgs.nixlore.dev>
In-Reply-To: <116325.rc593985557@nixpkgs.nixlore.dev>
References: <116325@nixpkgs.nixlore.dev> <116325.rc593985557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116325#discussion_r595588196
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/packageurl-python/default.nix b/pkgs/development/python-modules/packageurl-python/default.nix
> @@ -0,0 +1,22 @@
> +{ buildPythonPackage, fetchPypi, lib }:

Urgh. that is stupid. Fixed.
