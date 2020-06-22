From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hcloud: 1.7.0 -> 1.8.1
Date: Mon, 22 Jun 2020 12:54:03 +0000
Message-ID: <90480.rc443536530@nixpkgs.nixlore.dev>
In-Reply-To: <90480.patch.038e044c8392@nixpkgs.nixlore.dev>
References: <90480@nixpkgs.nixlore.dev> <90480.patch.038e044c8392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90480#discussion_r443536530
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hcloud/default.nix b/pkgs/development/python-modules/hcloud/default.nix
> @@ -12,11 +12,11 @@
>  
>  buildPythonPackage rec {
>    pname = "hcloud";
> -  version = "1.6.3";
> +  version = "1.7.1";

Also 1.8.0 is out since 3 hours: https://github.com/hetznercloud/hcloud-python/releases/tag/v1.8.0.
