From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pecan: apply the patch for SQLAlchemy 1.4.x
Date: Fri, 18 Jun 2021 15:59:55 +0000
Message-ID: <127362.rc654539952@nixpkgs.nixlore.dev>
In-Reply-To: <127362.rc654537509@nixpkgs.nixlore.dev>
References: <127362@nixpkgs.nixlore.dev> <127362.rc654537509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127362#discussion_r654539952
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pecan/default.nix b/pkgs/development/python-modules/pecan/default.nix
> @@ -54,5 +63,6 @@ buildPythonPackage rec {
>      description = "Pecan";
>      homepage = "http://www.pecanpy.org/";

homepage url changed.
