From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cc-wrapper: generating compile_commands.json using cc-wrapper
Date: Mon, 03 Oct 2022 20:28:31 +0000
Message-ID: <192694.rc986192519@nixpkgs.nixlore.dev>
In-Reply-To: <192694.rc982161023@nixpkgs.nixlore.dev>
References: <192694@nixpkgs.nixlore.dev> <192694.rc982161023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192694#discussion_r986192519
X-GitHub-Login: danielbarter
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

no not at all! Just confused about why all the punctuation etc is highlighted
