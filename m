From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ftgl: 2.1.3-rc5 -> 2.4.0; cimg: 2.9.6 -> 2.9.7; dialog: 1.3-2210306 -> 1.3-2210324; docutils: 0.16 -> 0.17.1; fme: refactor
Date: Tue, 27 Apr 2021 11:17:10 +0000
Message-ID: <120625.rc621110900@nixpkgs.nixlore.dev>
In-Reply-To: <120625.patch.78459891186a@nixpkgs.nixlore.dev>
References: <120625@nixpkgs.nixlore.dev> <120625.patch.78459891186a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120625#discussion_r621110900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
> @@ -30,8 +29,8 @@ buildPythonPackage rec {
>    '';
>  
>    meta = with lib; {
> -    description = "Python Documentation Utilities";
>      homepage = "http://docutils.sourceforge.net/";

Redirects to https://docutils.sourceforge.io/
