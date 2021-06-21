From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sendgrid: 6.7.0 -> 6.7.1
Date: Mon, 21 Jun 2021 12:24:33 +0000
Message-ID: <127508.rc655329807@nixpkgs.nixlore.dev>
In-Reply-To: <127508.rc654982632@nixpkgs.nixlore.dev>
References: <127508@nixpkgs.nixlore.dev> <127508.rc654982632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127508#discussion_r655329807
X-GitHub-Login: fabaff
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

Thanks a lot for the feedback. Hash updated.
