From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neogit: add missing dependency on plenary.nvim
Date: Thu, 08 Jul 2021 05:43:55 +0000
Message-ID: <129519.c876145405@nixpkgs.nixlore.dev>
In-Reply-To: <129519@nixpkgs.nixlore.dev>
References: <129519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129519#issuecomment-876145405
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, but I don't think so. NixOS 21.05 uses neovim 0.4.4 and this plugin requires >= 0.5 which is not available within nixpkgs.
