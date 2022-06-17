From: "tmarkovski" <tmarkovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trinsic-cli: 1.4.0 -> 1.5.0
Date: Fri, 17 Jun 2022 18:23:25 +0000
Message-ID: <176567.rc900413011@nixpkgs.nixlore.dev>
In-Reply-To: <176567.rc900386997@nixpkgs.nixlore.dev>
References: <176567@nixpkgs.nixlore.dev> <176567.rc900386997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176567#discussion_r900413011
X-GitHub-Login: tmarkovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trinsic-cli/default.nix b/pkgs/tools/admin/trinsic-cli/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "trinsic-cli";
> -  version = "1.4.0";
> +  version = "1.5.0";
>  
>    src = fetchurl {
>      url = "https://github.com/trinsic-id/sdk/releases/download/v${version}/trinsic-cli-vendor-${version}.tar.gz";
> -    sha256 = "sha256-Dxmjbd1Q2JNeET22Fte7bygd+oH3ZfovRTJh5xforuw=";
> +    sha256 = "028798865497919895e95da4368017b5eb342254ec9d3d592d0e14243fde744e";

Noted, thanks
