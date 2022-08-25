From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim nix tree-sitter grammar doesn't work
Date: Thu, 25 Aug 2022 11:35:29 +0000
Message-ID: <187834.c1227140565@nixpkgs.nixlore.dev>
In-Reply-To: <187834@nixpkgs.nixlore.dev>
References: <187834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187834#issuecomment-1227140565
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream tree-sitter-nix, not nvim-treesitter or tree-sitter/tree-sitter

The error you post is essentially identical to the error in that issue, I'm still not convinced this is an issue with how nixpkgs is packaging tree-sitter-nix

What version of `nvim-treesitter` are you using and what version of the grammar did it grab?
