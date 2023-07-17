From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.image-nvim: init at 2023-07-17
Date: Mon, 17 Jul 2023 21:40:19 +0000
Message-ID: <244038.c1638923688@nixpkgs.nixlore.dev>
In-Reply-To: <244038@nixpkgs.nixlore.dev>
References: <244038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244038#issuecomment-1638923688
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like magick is mandatory so this can't be merged before https://github.com/NixOS/nixpkgs/pull/243687 gets available. Waht would be nice afterwards is a check that it can load image.nvim (there are some examples in vim/overrides.nix)
