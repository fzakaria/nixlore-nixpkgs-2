From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkvtoolnix: 51.0.0 -> 53.0.0
Date: Mon, 08 Feb 2021 12:31:54 +0000
Message-ID: <112384.rc572009967@nixpkgs.nixlore.dev>
In-Reply-To: <112384.patch.56cea8b40e3c@nixpkgs.nixlore.dev>
References: <112384@nixpkgs.nixlore.dev> <112384.patch.56cea8b40e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112384#discussion_r572009967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libebml/default.nix b/pkgs/development/libraries/libebml/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libebml";
> -  version = "1.4.0";

Is this unrelated? If not put it into a separate commit.
