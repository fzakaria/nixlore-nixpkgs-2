From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: 3.14.6 -> 3.14.7
Date: Thu, 23 Sep 2021 12:55:01 +0000
Message-ID: <133994.rc714767238@nixpkgs.nixlore.dev>
In-Reply-To: <133994.patch.cb906083e5bc@nixpkgs.nixlore.dev>
References: <133994@nixpkgs.nixlore.dev> <133994.patch.cb906083e5bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133994#discussion_r714767238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdigidocpp/default.nix b/pkgs/development/libraries/libdigidocpp/default.nix
> @@ -1,26 +1,26 @@
> [...]
> -    libdigidoc minizip pcsclite opensc openssl xercesc
> +    minizip pcsclite opensc openssl xercesc
>      xml-security-c xsd zlib xalanc
>    ];
>  
>    meta = with lib; {
>      description = "Library for creating DigiDoc signature files";
>      homepage = "http://www.id.ee/";

https://www.id.ee/
