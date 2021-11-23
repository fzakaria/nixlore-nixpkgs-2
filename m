From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwbasic: init at 3.20
Date: Tue, 23 Nov 2021 00:12:36 +0000
Message-ID: <146963.rc754725930@nixpkgs.nixlore.dev>
In-Reply-To: <146963.rc753947087@nixpkgs.nixlore.dev>
References: <146963@nixpkgs.nixlore.dev> <146963.rc753947087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146963#discussion_r754725930
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bwbasic/default.nix b/pkgs/development/interpreters/bwbasic/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    description = "Bywater BASIC Interpreter";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ irenes ];
> +    platforms = platforms.all;
> +    homepage = "https://sourceforge.net/projects/bwbasic/";
> +  };
> +}
> +

Done.
