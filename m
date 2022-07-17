From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsrx: 1.0.0 -> 1.0.2
Date: Sun, 17 Jul 2022 17:28:03 +0000
Message-ID: <181496.rc922872568@nixpkgs.nixlore.dev>
In-Reply-To: <181496.rc922616953@nixpkgs.nixlore.dev>
References: <181496@nixpkgs.nixlore.dev> <181496.rc922616953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181496#discussion_r922872568
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fsrx/default.nix b/pkgs/tools/misc/fsrx/default.nix
> @@ -2,16 +2,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "fsrx";
> -  version = "1.0.0";
> +  version = "1.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "coloradocolby";

Oh, I didn't even notice.
