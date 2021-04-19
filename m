From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: 5.13.0 -> 5.16.1
Date: Mon, 19 Apr 2021 20:15:38 +0000
Message-ID: <119858.rc616147820@nixpkgs.nixlore.dev>
In-Reply-To: <119858.rc616128535@nixpkgs.nixlore.dev>
References: <119858@nixpkgs.nixlore.dev> <119858.rc616128535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119858#discussion_r616147820
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -26,11 +26,11 @@
> [...]
>    pname = "calibre";
> -  version = "5.13.0";
> +  version = "5.16.1";
>  
>    src = fetchurl {
>      url = "https://download.calibre-ebook.com/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-GDFAZxZmkio7e7kVjhYqhNdhXIlUPJF0iMWVl0uWVCM=";
> +    sha256 = "1cbjrmrdxn3l65d60gi9bk53hr946vbkp1n6g6ryfd068ddw4dcm";

Done
