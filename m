From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.none-ls-nvim: init at 2023-10-01
Date: Fri, 13 Oct 2023 11:34:30 +0000
Message-ID: <258774.c1761366292@nixpkgs.nixlore.dev>
In-Reply-To: <258774@nixpkgs.nixlore.dev>
References: <258774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258774#issuecomment-1761366292
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't remove null-ls just yet as I believe it's quite popular. What we could do is display a warning with an advice about possible replaciements. It seems to me there is no clear "winner" yet, between conform,nvim, none-ls etc. Lazyvim has started using conform.nvim I think. Is none-ls a drop in replacement for null-ls ? ie., does the setup need to be changed ?
