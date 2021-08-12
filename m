From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Luarocks pyupdater
Date: Thu, 12 Aug 2021 22:11:33 +0000
Message-ID: <132473.c898001481@nixpkgs.nixlore.dev>
In-Reply-To: <132473@nixpkgs.nixlore.dev>
References: <132473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132473#issuecomment-898001481
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working to improve luarocks2nix to better handle bare git repos so that the vim-plugin infra can handle lua plugin betters (for neovim). Right now lua plugins work but they have to be uploaded to luarocks.org and I dont expect vim plugin authors to do that, hence my changes.
