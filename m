From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4c: init at 1.2.2.1
Date: Thu, 18 Aug 2022 17:35:28 +0000
Message-ID: <167999.rc949420514@nixpkgs.nixlore.dev>
In-Reply-To: <167999.patch.97f1bb2f9906@nixpkgs.nixlore.dev>
References: <167999@nixpkgs.nixlore.dev> <167999.patch.97f1bb2f9906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167999#discussion_r949420514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/p4c/default.nix b/pkgs/development/compilers/p4c/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    homepage = "https://github.com/p4lang/p4c";
> +    description = "Reference compiler for the P4 programming language";
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ raitobezarius ];
> +    license = licenses.asl20;
> +  };
> +}
> +

One new line to much.
