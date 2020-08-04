From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimplugins: add localvimrc, golden-ratio, and vim-rails
Date: Tue, 04 Aug 2020 19:49:36 +0000
Message-ID: <93251.rc465291473@nixpkgs.nixlore.dev>
In-Reply-To: <93251.patch.fa60bfb345e1@nixpkgs.nixlore.dev>
References: <93251@nixpkgs.nixlore.dev> <93251.patch.fa60bfb345e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93251#discussion_r465291473
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
> @@ -96,6 +96,7 @@ elixir-editors/vim-elixir
>  elmcast/elm-vim
>  elzr/vim-json
>  embear/vim-localvimrc
> +embear/vim-localvimrc

this file was already added, please drop commit
`git rebase -i` makes this easy
