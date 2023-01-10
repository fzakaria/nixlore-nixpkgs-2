From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tsserver starts with `Cannot find package 'typescript'`
Date: Tue, 10 Jan 2023 23:33:41 +0000
Message-ID: <210051.c1378034059@nixpkgs.nixlore.dev>
In-Reply-To: <210051@nixpkgs.nixlore.dev>
References: <210051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210051#issuecomment-1378034059
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like it is a known issue: 
https://www.reddit.com/r/NixOS/comments/xcecge/homemanager_nvim_lsp_config/
https://github.com/typescript-language-server/typescript-language-server/issues/411
https://github.com/neovim/nvim-lspconfig/issues/260

I will try the fix and report back
