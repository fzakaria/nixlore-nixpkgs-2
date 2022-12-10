From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 16.2.3 -> 16.2.4
Date: Sat, 10 Dec 2022 16:02:13 +0000
Message-ID: <205456.rc1045102340@nixpkgs.nixlore.dev>
In-Reply-To: <205456.patch.d79996799781@nixpkgs.nixlore.dev>
References: <205456@nixpkgs.nixlore.dev> <205456.patch.d79996799781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205456#discussion_r1045102340
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -49,8 +49,8 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "vmware-workstation";
> -  version = "16.2.3";
> -  build = "19376536";
> +  version = "16.2.4";

What about an update to 17.0.0?
