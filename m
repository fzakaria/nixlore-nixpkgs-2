From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-figlet: init at 2022-12-08
Date: Mon, 21 Aug 2023 21:24:38 +0000
Message-ID: <249914.rc1300661214@nixpkgs.nixlore.dev>
In-Reply-To: <249914.rc1298524654@nixpkgs.nixlore.dev>
References: <249914@nixpkgs.nixlore.dev> <249914.rc1298524654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249914#discussion_r1300661214
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -872,6 +872,7 @@ https://github.com/catppuccin/vim/,HEAD,catppuccin-vim
>  https://github.com/inkarkat/vim-AdvancedSorters/,,vim-advanced-sorters
>  https://github.com/Konfekt/vim-CtrlXA/,,
>  https://github.com/konfekt/vim-DetectSpellLang/,,
> +https://github.com/fadein/vim-FIGlet/,HEAD,

The convention is for attribute names to be in (lower) kebab case, and GitHub URLs are case-insensitive. Some of the other plugins might have been added before the convention was formed.
