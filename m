From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Fri, 04 Mar 2022 11:29:25 +0000
Message-ID: <162538.rc819492634@nixpkgs.nixlore.dev>
In-Reply-To: <162538.rc819482240@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.rc819482240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r819492634
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame-gui/default.nix b/pkgs/development/python-modules/pygame-gui/default.nix
> @@ -9,14 +9,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pygame-gui";
> -  version = "0.6.4";
> +  version = "064";

Will drop that commit 689a2ecafd64c77dfd1b45d3f606d26420f5a71c in the next rebase.
