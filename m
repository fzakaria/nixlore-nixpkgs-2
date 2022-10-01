From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cc-wrapper: generating compile_commands.json using cc-wrapper
Date: Sat, 01 Oct 2022 20:35:05 +0000
Message-ID: <192694.rc985142073@nixpkgs.nixlore.dev>
In-Reply-To: <192694.rc982161023@nixpkgs.nixlore.dev>
References: <192694@nixpkgs.nixlore.dev> <192694.rc982161023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192694#discussion_r985142073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mini-compile-commands/default.nix b/pkgs/development/tools/mini-compile-commands/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +        license = licenses.gpl3;
> +        maintainers = with maintainers; [ danielbarter ];
> +        platforms = platforms.linux;
> +      };
> +
> +
> +    };
> +}

no, eyeballed it. Something wrong with it?
