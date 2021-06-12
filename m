From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-json: init at 4.4.1
Date: Sat, 12 Jun 2021 15:15:27 +0000
Message-ID: <126646.rc650403022@nixpkgs.nixlore.dev>
In-Reply-To: <126646.patch.316d7e2da452@nixpkgs.nixlore.dev>
References: <126646@nixpkgs.nixlore.dev> <126646.patch.316d7e2da452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126646#discussion_r650403022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    homepage = "https://savannah.nongnu.org/projects/guile-json";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ ethancedwards8 ];
> +    platforms = platforms.linux;
> +  };
> +}
> +
> +

To many final new lines.
