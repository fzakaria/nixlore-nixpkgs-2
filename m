From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odafileconverter: 21.7.0.0 -> 21.11.0.0
Date: Sun, 06 Dec 2020 22:13:59 +0000
Message-ID: <101848.rc537135513@nixpkgs.nixlore.dev>
In-Reply-To: <101848.rc531248139@nixpkgs.nixlore.dev>
References: <101848@nixpkgs.nixlore.dev> <101848.rc531248139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101848#discussion_r537135513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/odafileconverter/default.nix b/pkgs/applications/graphics/odafileconverter/default.nix
> @@ -14,8 +14,8 @@ in mkDerivation {
>  
>    src = fetchurl {
>      # NB: this URL is not stable (i.e. the underlying file and the corresponding version will change over time)
> -    url = "https://download.opendesign.com/guestfiles/ODAFileConverter/ODAFileConverter_QT5_lnxX64_7.2dll.deb";
> -    sha256 = "0sa21nnwzqb6g7gl0z43smqgcd9h3xipj3cq2cl7ybfh3cvcxfi9";
> +    url = "https://download.opendesign.com/guestfiles/Demo/ODAFileConverter_QT5_lnxX64_7.2dll_21.9.deb";

Some packages like this are mirrored on web.archive.org.
