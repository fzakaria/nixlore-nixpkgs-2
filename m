From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appeditor: 1.1.0 -> 1.1.1
Date: Thu, 07 Jan 2021 14:46:16 +0000
Message-ID: <108669.rc553372169@nixpkgs.nixlore.dev>
In-Reply-To: <108669.patch.73049611c2aa@nixpkgs.nixlore.dev>
References: <108669@nixpkgs.nixlore.dev> <108669.patch.73049611c2aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108669#discussion_r553372169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/appeditor/default.nix b/pkgs/applications/misc/appeditor/default.nix
> @@ -15,7 +15,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "appeditor";
> -  version = "1.1.0";
> +  version = "1.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "donadigo";

Why is the hash not changed?
