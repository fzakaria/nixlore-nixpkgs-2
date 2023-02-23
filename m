From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: tree-sitter-smali: init at v0.0.2
Date: Thu, 23 Feb 2023 04:05:00 +0000
Message-ID: <217788.c1441191740@nixpkgs.nixlore.dev>
In-Reply-To: <217788@nixpkgs.nixlore.dev>
References: <217788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217788#issuecomment-1441191740
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/community/community/discussions/48173

We can go with the alternative solution:

> manually update only nvim-treesitter [here](https://github.com/NixOS/nixpkgs/blob/af735e7623db2c72d5aa506bcef19fbb946f2b5e/pkgs/applications/editors/vim/plugins/generated.nix#L6480) and run `pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py`

I can do that in a new PR if you want help
