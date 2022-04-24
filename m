From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devspace: init at 5.18.4
Date: Sun, 24 Apr 2022 08:51:24 +0000
Message-ID: <169625.rc857091810@nixpkgs.nixlore.dev>
In-Reply-To: <169625.rc856290157@nixpkgs.nixlore.dev>
References: <169625@nixpkgs.nixlore.dev> <169625.rc856290157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169625#discussion_r857091810
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/devspace/default.nix b/pkgs/development/tools/misc/devspace/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0s5117cgxgrxfki5drvg6d22dvrjffa03bi644zdl1p631r599r1";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  doCheck = false;
> +

Done :heavy_check_mark:
