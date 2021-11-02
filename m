From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add Rukiza/tree-sitter-prolog
Date: Tue, 02 Nov 2021 02:44:13 +0000
Message-ID: <144184.c957048617@nixpkgs.nixlore.dev>
In-Reply-To: <144184@nixpkgs.nixlore.dev>
References: <144184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144184#issuecomment-957048617
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does it work for you? tested on neovim with nvim-treesitter

```
  - ERROR: Impossible to load parser for prolog: ...0.5.1/share/nvim/runtime/lua/vim/treesitter/language.lua:33: ABI version mismatch for /nix/store/6x0vn8a52m9d4ak9nqcgy9f1qdw99qi1-vim-pack-dir/pack/all/start/nvim-treesitter/parser/prolog.so: supported between 13 and 13, found 10
```
