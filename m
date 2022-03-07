From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Mon, 07 Mar 2022 11:19:58 +0000
Message-ID: <162538.rc820610606@nixpkgs.nixlore.dev>
In-Reply-To: <162538.r901553976@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.r901553976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r820610606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
> @@ -23,15 +23,15 @@
>  
>  buildPythonPackage rec {
>    pname = "tensorboard";
> -  version = "2.6.0";
> +  version = "2.8.0";

I think you added this by accident to the pyopengl commit.
