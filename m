From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Mon, 03 Jan 2022 17:10:09 +0000
Message-ID: <153228.rc777600578@nixpkgs.nixlore.dev>
In-Reply-To: <153228.rc777471553@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.rc777471553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r777600578
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    fpc
> +    lazarus
> +    which
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    gtk2

Well... you tried at least :man_shrugging: I'm sorry for the hassle :disappointed:
