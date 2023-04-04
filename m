From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bom: 0.4.1 --> 0.5.1
Date: Tue, 04 Apr 2023 06:30:33 +0000
Message-ID: <224534.rc1156788642@nixpkgs.nixlore.dev>
In-Reply-To: <224534.rc1156784447@nixpkgs.nixlore.dev>
References: <224534@nixpkgs.nixlore.dev> <224534.rc1156784447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224534#discussion_r1156788642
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

While this does not seem to be true upstream: https://github.com/kubernetes-sigs/bom/compare/v0.4.1...v0.5.1
