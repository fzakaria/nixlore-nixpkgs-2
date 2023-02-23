From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_vimPlugins.vim-trailing-whitespace:_fix_add_dynamic?= =?utf-8?q?_TerminalOpen_for_=E2=80=A6?=
Date: Thu, 23 Feb 2023 12:44:58 +0000
Message-ID: <217838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217838
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vimPlugins.vim-trailing-whitespace: fix add dynamic TerminalOpen for both vim and nvim

Patch: https://github.com/bronson/vim-trailing-whitespace/pull/30

(or else this plugin errors every time a file is opened at neovim)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217838
base-commit: 0186a7beff982c74451b617ebeb99b893c547b9e
