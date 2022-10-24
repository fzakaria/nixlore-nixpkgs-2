From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: 22.8.0 -> 22.10.0
Date: Mon, 24 Oct 2022 10:40:22 +0000
Message-ID: <194899.rc1003157769@nixpkgs.nixlore.dev>
In-Reply-To: <194899.rc1002596675@nixpkgs.nixlore.dev>
References: <194899@nixpkgs.nixlore.dev> <194899.rc1002596675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194899#discussion_r1003157769
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -21,15 +24,17 @@
>  
>  buildPythonPackage rec {
>    pname = "black";
> -  version = "22.8.0";
> +  version = "22.10.0";

Done in https://github.com/NixOS/nixpkgs/pull/194899/commits/2b0bd6c93f83e483441c4a79d8980a7d2fe38105
