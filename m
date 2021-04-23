From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.11.12 -> 0.11.13
Date: Fri, 23 Apr 2021 23:31:42 +0000
Message-ID: <120299.rc619541271@nixpkgs.nixlore.dev>
In-Reply-To: <120299.rc619001819@nixpkgs.nixlore.dev>
References: <120299@nixpkgs.nixlore.dev> <120299.rc619001819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120299#discussion_r619541271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/esbuild/default.nix b/pkgs/development/tools/esbuild/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "evanw";
>      repo = "esbuild";
>      rev = "v${version}";
> -    sha256 = "1mxj4mrq1zbvv25alnc3s36bhnnhghivgwp45a7m3cp1389ffcd1";
> +    sha256 = "0v358n2vpa1l1a699zyq43yzb3lcxjp3k4acppx0ggva05qn9zd1";
>    };
>  
>    vendorSha256 = "1n5538yik72x94vzfq31qaqrkpxds5xys1wlibw2gn2am0z5c06q";

Nope. go.mod did not change since the last release.
