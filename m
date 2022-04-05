From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update.py: updater vim updater
Date: Tue, 05 Apr 2022 16:05:49 +0000
Message-ID: <166941.rc842990175@nixpkgs.nixlore.dev>
In-Reply-To: <166941.patch.d525753eacb4@nixpkgs.nixlore.dev>
References: <166941@nixpkgs.nixlore.dev> <166941.patch.d525753eacb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166941#discussion_r842990175
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -1,1010 +1,1012 @@
> [...]
> +https://github.com/neoclide/coc-denite/,,
> +https://github.com/antoinemadec/coc-fzf/,,
> +https://github.com/josa42/coc-lua/,,
> +https://github.com/neoclide/coc-neco/,,
> +https://github.com/iamcco/coc-spell-checker/,,
> +https://github.com/coc-extensions/coc-svelte/,,
> +https://github.com/iamcco/coc-tailwindcss/,,
> +https://github.com/neoclide/coc.nvim/,,release

here it should be ...,release,
