From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sendgrid: 6.7.0 -> 6.7.1
Date: Sun, 20 Jun 2021 20:06:28 +0000
Message-ID: <127508.rc654982632@nixpkgs.nixlore.dev>
In-Reply-To: <127508.patch.115e5250cbf9@nixpkgs.nixlore.dev>
References: <127508@nixpkgs.nixlore.dev> <127508.patch.115e5250cbf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127508#discussion_r654982632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sendgrid/default.nix b/pkgs/development/python-modules/sendgrid/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "sendgrid";
> -  version = "6.7.0";
> +  version = "6.7.1";
>  
>    src = fetchFromGitHub {
>      owner = pname;

Missing hash change.
