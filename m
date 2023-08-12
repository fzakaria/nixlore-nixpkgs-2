From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Vim plugins
Date: Sat, 12 Aug 2023 20:26:51 +0000
Message-ID: <248762.rc1292479838@nixpkgs.nixlore.dev>
In-Reply-To: <248762.patch.28b79ea664ba@nixpkgs.nixlore.dev>
References: <248762@nixpkgs.nixlore.dev> <248762.patch.28b79ea664ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248762#discussion_r1292479838
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -356,6 +359,7 @@ https://github.com/cocopon/iceberg.vim/,,
>  https://github.com/idris-hackers/idris-vim/,,
>  https://github.com/edwinb/idris2-vim/,,
>  https://github.com/3rd/image.nvim/,HEAD,
> +https://github.com/samodostal/image.nvim/,HEAD,

we already have a `image-nvim`, please consider giving this an alias
