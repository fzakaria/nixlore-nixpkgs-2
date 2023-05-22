From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyperscan: init at 0.2.2
Date: Mon, 22 May 2023 21:06:24 +0000
Message-ID: <232314.rc1201102367@nixpkgs.nixlore.dev>
In-Reply-To: <232314.rc1201046991@nixpkgs.nixlore.dev>
References: <232314@nixpkgs.nixlore.dev> <232314.rc1201046991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232314#discussion_r1201102367
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vectorscan/default.nix b/pkgs/development/libraries/vectorscan/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    ragel
> +    util-linux
> +    python3
> +  ];
> +
> +  buildInputs = [
> +    boost
> +  ];

You are right, my bad
