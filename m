From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aribb25: init at 0.2.7
Date: Thu, 01 Oct 2020 21:27:09 +0000
Message-ID: <96553.rc498521733@nixpkgs.nixlore.dev>
In-Reply-To: <96553.patch.fec8ae5ba677@nixpkgs.nixlore.dev>
References: <96553@nixpkgs.nixlore.dev> <96553.patch.fec8ae5ba677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96553#discussion_r498521733
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4583,7 +4583,7 @@ in
>  
>    isync = callPackage ../tools/networking/isync { };
>  
> -  itm-tools = callPackage ../development/tools/misc/itm-tools { };

There's a bunch of extraneous whitespace cleaning in this file.
