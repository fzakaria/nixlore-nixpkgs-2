From: "fishi0x01" <fishi0x01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsh: init at 0.7.2
Date: Sat, 28 Nov 2020 00:59:28 +0000
Message-ID: <99565.rc531815933@nixpkgs.nixlore.dev>
In-Reply-To: <99565.rc531811084@nixpkgs.nixlore.dev>
References: <99565@nixpkgs.nixlore.dev> <99565.rc531811084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99565#discussion_r531815933
X-GitHub-Login: fishi0x01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vsh/default.nix b/pkgs/tools/misc/vsh/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    maintainers = with maintainers; [ fishi0x01 ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +  };
> +}
> +
> +
> +
> +

Good catch :+1:  Fixed.
