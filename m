From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-ssh: init at 0.13.1
Date: Mon, 21 Jun 2021 14:40:46 +0000
Message-ID: <127615.rc655437410@nixpkgs.nixlore.dev>
In-Reply-To: <127615.rc655199031@nixpkgs.nixlore.dev>
References: <127615@nixpkgs.nixlore.dev> <127615.rc655199031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127615#discussion_r655437410
X-GitHub-Login: ethancedwards8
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

Smh, I do that every time.
