From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.ilua: init at 0.2.1
Date: Thu, 27 Jan 2022 00:44:37 +0000
Message-ID: <156866.rc793166314@nixpkgs.nixlore.dev>
In-Reply-To: <156866.rc793051776@nixpkgs.nixlore.dev>
References: <156866@nixpkgs.nixlore.dev> <156866.rc793051776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156866#discussion_r793166314
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ilua/default.nix b/pkgs/development/python-modules/ilua/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    pygments
> +    termcolor
> +    txzmq
> +  ];
> +
> +  # No tests found
> +  doCheck = false;
> +

Done
