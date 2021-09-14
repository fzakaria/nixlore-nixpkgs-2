From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastavro: init at 1.4.4
Date: Tue, 14 Sep 2021 22:14:24 +0000
Message-ID: <137685.rc708687822@nixpkgs.nixlore.dev>
In-Reply-To: <137685.rc708084973@nixpkgs.nixlore.dev>
References: <137685@nixpkgs.nixlore.dev> <137685.rc708084973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137685#discussion_r708687822
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastavro/default.nix b/pkgs/development/python-modules/fastavro/default.nix
> @@ -0,0 +1,51 @@
> +{ buildPythonPackage
> +, cython
> +, dateutil

Fixed in https://github.com/NixOS/nixpkgs/pull/137685/commits/b60778371ad26bba37b2d3fc3474b3dbc15cb9fd.
