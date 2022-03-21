From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Mon, 21 Mar 2022 10:58:27 +0000
Message-ID: <147658.c1073755715@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-1073755715
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still dont get the real reason why it's needed. Can we have an example of a treesitter grammar that fails build ? Have you tried taking this to https://github.com/nvim-treesitter/nvim-treesitter/ since I suppose that's what you rely on ?
