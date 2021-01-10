From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Sun, 10 Jan 2021 11:13:45 +0000
Message-ID: <108923.rc554551517@nixpkgs.nixlore.dev>
In-Reply-To: <108923.rc554539754@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev> <108923.rc554539754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#discussion_r554551517
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
> @@ -16,19 +18,15 @@
>  
>  buildPythonPackage rec {
>    pname = "tensorflow-tensorboard";
> -  version = "2.1.0";
> +  version = "2.4.0";
>    format = "wheel";

Done.
