From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cmp-beancount: init at 2022-11-27
Date: Fri, 14 Jul 2023 14:16:34 +0000
Message-ID: <243474.rc1263790574@nixpkgs.nixlore.dev>
In-Reply-To: <243474.patch.ff0e55ff2267@nixpkgs.nixlore.dev>
References: <243474@nixpkgs.nixlore.dev> <243474.patch.ff0e55ff2267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243474#discussion_r1263790574
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1373,6 +1373,19 @@ final: prev:
> [...]
> +      owner = "crispgm";
> +      repo = "cmp-beancount";
> +      rev = "da154ea94d598e6649d6ad01efa0a8611eff460d";
> +      sha256 = "14y2h8g5ddcf2rqwgrrsk8m3j4wmk26vdlqzx439n893dzmzd2yg";
> +    };
> +    meta.homepage = "https://github.com/crispgm/cmp-beancount/";
> +  };
> +;

Oops.
