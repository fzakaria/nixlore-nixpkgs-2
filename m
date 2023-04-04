From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bom: 0.4.1 --> 0.5.1
Date: Tue, 04 Apr 2023 06:32:05 +0000
Message-ID: <224534.rc1156789792@nixpkgs.nixlore.dev>
In-Reply-To: <224534.rc1156784447@nixpkgs.nixlore.dev>
References: <224534@nixpkgs.nixlore.dev> <224534.rc1156784447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224534#discussion_r1156789792
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/bom/default.nix b/pkgs/tools/admin/bom/default.nix
> @@ -6,7 +6,7 @@
>  
>  buildGoModule rec {
>    pname = "bom";
> -  version = "0.4.1";
> +  version = "0.5.1";

I think the new hash should be `sha256-/a+0kQn2m5JFxhlgs1pUeyWwwqVFrRbYCyUfcLsNGz8=`.
