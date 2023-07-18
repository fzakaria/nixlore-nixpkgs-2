From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.image-nvim: init at 2023-07-17
Date: Tue, 18 Jul 2023 00:56:09 +0000
Message-ID: <244038.c1639113810@nixpkgs.nixlore.dev>
In-Reply-To: <244038@nixpkgs.nixlore.dev>
References: <244038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244038#issuecomment-1639113810
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I added the magick and treesitter dependencies with `overrides.nix`. I'll see if I can add a `vimCommandCheck` later, although I don't think image.nvim exposes any commands right now.
