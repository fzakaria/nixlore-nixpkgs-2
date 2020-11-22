From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rehex: init at 0.3.1
Date: Sun, 22 Nov 2020 08:15:45 +0000
Message-ID: <104510.rc528299777@nixpkgs.nixlore.dev>
In-Reply-To: <104510.rc528283092@nixpkgs.nixlore.dev>
References: <104510@nixpkgs.nixlore.dev> <104510.rc528283092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104510#discussion_r528299777
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rehex/default.nix b/pkgs/applications/editors/rehex/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      engineering, and everything else.
> +    '';
> +    homepage = "https://github.com/solemnwarning/rehex";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ markus1189 ];
> +    platforms = platforms.all;
> +  };
> +}

Added you as a maintainer and enabled darwin support, thanks! :sunglasses:
