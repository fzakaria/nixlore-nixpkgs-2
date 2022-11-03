From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Thu, 03 Nov 2022 04:20:05 +0000
Message-ID: <199294.rc1012482277@nixpkgs.nixlore.dev>
In-Reply-To: <199294.rc1012478044@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev> <199294.rc1012478044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#discussion_r1012482277
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31755,6156 +31757,4 @@ with pkgs;
>  
>    sonic-pi = libsForQt5.callPackage ../applications/audio/sonic-pi { };
>  
> -  stag = callPackage ../applications/misc/stag {

Yeah I have no idea what I did in that commit, just fixed it all haha
