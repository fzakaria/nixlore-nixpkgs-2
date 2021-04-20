From: "mlvzk" <mlvzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manix: 0.6.2 -> 0.6.3
Date: Tue, 20 Apr 2021 20:38:06 +0000
Message-ID: <119912.rc617015687@nixpkgs.nixlore.dev>
In-Reply-To: <119912.rc616863081@nixpkgs.nixlore.dev>
References: <119912@nixpkgs.nixlore.dev> <119912.rc616863081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119912#discussion_r617015687
X-GitHub-Login: mlvzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/manix/default.nix b/pkgs/tools/nix/manix/default.nix
> @@ -2,18 +2,18 @@
> [...]
>      owner = "mlvzk";
>      repo  = pname;
>      rev = "v${version}";
> -    sha256 = "0fv3sgzwjsgq2h1177r8r1cl5zrfja4ll801sd0bzj3nzmkyww7p";
> +    sha256 = "1b7xi8c2drbwzfz70czddc4j33s7g1alirv12dwl91hbqxifx8qs";
>    };
>  
>    buildInputs = lib.optional stdenv.isDarwin [ darwin.Security ];

Done https://github.com/NixOS/nixpkgs/pull/119912/commits/e1db02b6a769ebab390c09d46948f7ea2c9875a4
