From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: add rydesun/tree-sitter-dot and update grammars
Date: Wed, 15 Sep 2021 16:42:50 +0000
Message-ID: <137955.c920186078@nixpkgs.nixlore.dev>
In-Reply-To: <137955@nixpkgs.nixlore.dev>
References: <137955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137955#issuecomment-920186078
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with nvim-treesitter, i got two new errors with fennel

  - ERROR: fennel(highlights): ...ed-0.5.0/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 78
  - ERROR: fennel(locals): ...ed-0.5.0/share/nvim/runtime/lua/vim/treesitter/query.lua:161: query: invalid node type at position 23
