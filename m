From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Tue, 26 Oct 2021 10:53:42 +0000
Message-ID: <141264.rc736403591@nixpkgs.nixlore.dev>
In-Reply-To: <141264.rc735726429@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.rc735726429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r736403591
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3477,8 +3477,6 @@ with pkgs;
>  
>    replay-sorcery = callPackage ../tools/video/replay-sorcery { };
>  
> -  ring-daemon = callPackage ../applications/networking/instant-messengers/ring-daemon { };

Thanks!
