From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-cli: 1.16.2 -> 1.17.0
Date: Wed, 26 Oct 2022 05:40:55 +0000
Message-ID: <197810.rc1005243763@nixpkgs.nixlore.dev>
In-Reply-To: <197810.rc1005211953@nixpkgs.nixlore.dev>
References: <197810@nixpkgs.nixlore.dev> <197810.rc1005211953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197810#discussion_r1005243763
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/temporal-cli/default.nix b/pkgs/applications/networking/cluster/temporal-cli/default.nix
> @@ -1,23 +1,23 @@
> [...]
>    };
>  
> -  vendorSha256 = "sha256-kczmoP32/V0HHeC3Mr+giuMB+McVTNeC2F+t1ohY4/U=";
> +  vendorSha256 = "sha256-9bgovXVj+qddfDSI4DTaNYH4H8Uc4DZqeVYG5TWXTNw=";
>  
>    ldflags = [ "-s" "-w" ];
>  
> -  passthru.tests.version = testers.testVersion {

Because of the /homeless-shelter writing error.
