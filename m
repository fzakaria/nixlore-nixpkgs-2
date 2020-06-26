From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frameioclient: add package to nixpkgs
Date: Fri, 26 Jun 2020 04:58:59 +0000
Message-ID: <91464.rc445967697@nixpkgs.nixlore.dev>
In-Reply-To: <91464.rc445730025@nixpkgs.nixlore.dev>
References: <91464@nixpkgs.nixlore.dev> <91464.rc445730025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91464#discussion_r445967697
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7533,6 +7533,8 @@ in {
>  
>    rxv     = callPackage ../development/python-modules/rxv     { };
>  
> +  frameioclient = callPackage ../development/python-modules/frameioclient { };
> +

that's fine :)
