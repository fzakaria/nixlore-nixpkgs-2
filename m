From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asc-key-to-qr-code-gif: 20180613 -> 20200304
Date: Thu, 05 May 2022 16:54:29 +0000
Message-ID: <142115.rc866124776@nixpkgs.nixlore.dev>
In-Reply-To: <142115.rc731227686@nixpkgs.nixlore.dev>
References: <142115@nixpkgs.nixlore.dev> <142115.rc731227686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142115#discussion_r866124776
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/asc-key-to-qr-code-gif/default.nix b/pkgs/tools/security/asc-key-to-qr-code-gif/default.nix
> @@ -1,12 +1,14 @@
> [...]
> -
>  stdenv.mkDerivation {
>    pname = "asc-key-to-qr-code-gif";
> -  version = "20180613";
> +  version = "20200304";
>  
>    src = fetchFromGitHub {
>      owner = "yishilin14";

sandro means that the rev and sha256 need to be updated
