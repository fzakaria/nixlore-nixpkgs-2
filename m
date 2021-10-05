From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jaeger-client: init 4.6.1
Date: Tue, 05 Oct 2021 20:36:34 +0000
Message-ID: <139316.rc722665129@nixpkgs.nixlore.dev>
In-Reply-To: <139316.rc722663076@nixpkgs.nixlore.dev>
References: <139316@nixpkgs.nixlore.dev> <139316.rc722663076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139316#discussion_r722665129
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9931,6 +9941,8 @@ in {
>  
>    zerorpc = callPackage ../development/python-modules/zerorpc { };
>  
> +  zest_releaser = callPackage ../development/python-modules/zest_releaser { };

Done
