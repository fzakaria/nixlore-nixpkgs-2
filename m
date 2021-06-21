From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-ssh: init at 0.13.1
Date: Mon, 21 Jun 2021 08:59:58 +0000
Message-ID: <127615.rc655199031@nixpkgs.nixlore.dev>
In-Reply-To: <127615.patch.5d497fd7dde3@nixpkgs.nixlore.dev>
References: <127615@nixpkgs.nixlore.dev> <127615.patch.5d497fd7dde3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127615#discussion_r655199031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    homepage = "https://github.com/artyom-poptsov/guile-ssh";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ ethancedwards8 ];
> +    platforms = platforms.linux;
> +  };
> +}
> +
> +

To many final new lines.
