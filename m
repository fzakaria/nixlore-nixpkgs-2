From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins.efmls-configs-nvim: init at 2023-08-19
Date: Sat, 19 Aug 2023 18:48:39 +0000
Message-ID: <250233.rc1299240115@nixpkgs.nixlore.dev>
In-Reply-To: <250233.patch.53b7ecb4945e@nixpkgs.nixlore.dev>
References: <250233@nixpkgs.nixlore.dev> <250233.patch.53b7ecb4945e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250233#discussion_r1299240115
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
> @@ -19,6 +19,9 @@
>          "date": "2022-10-20",
>          "new": "neodev-nvim"
>      },
> +    "nvchad-extensions": {
> +        "date": "2023-08-19"

might be worth mentioning nvchad-ui here since that seems to be the successor of the repo: https://github.com/NvChad/NvChad/issues/2295
