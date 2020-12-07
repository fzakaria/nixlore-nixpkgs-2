From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] conjure: set branch to master; add vim-oscyank, nvim-scrollview
Date: Mon, 07 Dec 2020 21:45:33 +0000
Message-ID: <106281.rc537855832@nixpkgs.nixlore.dev>
In-Reply-To: <106281.rc537847791@nixpkgs.nixlore.dev>
References: <106281@nixpkgs.nixlore.dev> <106281.rc537847791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106281#discussion_r537855832
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
> @@ -394,6 +394,7 @@ nvim-treesitter/nvim-treesitter-textobjects
>  nvim-treesitter/playground
>  ocaml/vim-ocaml
>  octol/vim-cpp-enhanced-highlight
> +ojroques/vim-oscyank@main

yes, without that `update.py` fails with 404 on atom feed request.
