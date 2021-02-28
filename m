From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.skybellpy: init at 0.6.3
Date: Sun, 28 Feb 2021 13:19:38 +0000
Message-ID: <112991.rc584294470@nixpkgs.nixlore.dev>
In-Reply-To: <112991.rc584155831@nixpkgs.nixlore.dev>
References: <112991@nixpkgs.nixlore.dev> <112991.rc584155831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112991#discussion_r584294470
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skybellpy/default.nix b/pkgs/development/python-modules/skybellpy/default.nix
> @@ -0,0 +1,49 @@
> +{ lib
> +, asynctest
> +, buildPythonPackage
> +, colorlog
> +, fetchFromGitHub
> +, pytest-cov
> +, pytest-mock

Thanks, removed.
