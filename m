From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrussian-cli: init at 1.0.0
Date: Wed, 21 Apr 2021 01:36:46 +0000
Message-ID: <120012.rc617141906@nixpkgs.nixlore.dev>
In-Reply-To: <120012.patch.21ab9be498cd@nixpkgs.nixlore.dev>
References: <120012@nixpkgs.nixlore.dev> <120012.patch.21ab9be498cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120012#discussion_r617141906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/openrussian-cli/default.nix b/pkgs/misc/openrussian-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    homepage    = "https://github.com/rhaberkorn/openrussian-cli";
> +    description = "Offline Console Russian Dictionary (based on openrussian.org)";
> +    license     = with licenses; [ gpl3 mit cc-by-sa-40 ];
> +    maintainers = with maintainers; [ zane ];
> +    platforms   = platforms.unix;
> +  };
> +}
> +

One final new line to much.
