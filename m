From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.20.7 -> 0.20.8
Date: Sat, 08 Apr 2023 17:19:43 +0000
Message-ID: <225148.c1500937785@nixpkgs.nixlore.dev>
In-Reply-To: <225148@nixpkgs.nixlore.dev>
References: <225148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225148#issuecomment-1500937785
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nxipkgs-review looks broken for me, it builds 1300 packages (mostly vim plugins) than shows up with an internal error. Plugins  build fine, neovim and emacs too so merging this since it's a neovim 0.9 blocker.
