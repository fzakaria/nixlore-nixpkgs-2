From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.catppuccin-vim: init at 2022-06-06
Date: Mon, 13 Jun 2022 16:59:46 +0000
Message-ID: <177376.c1154163503@nixpkgs.nixlore.dev>
In-Reply-To: <177376@nixpkgs.nixlore.dev>
References: <177376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177376#issuecomment-1154163503
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the update commit breaks vim-clap as `nixpkgs-review pr 177376` will show you.
```
1 package failed to build:
vimPlugins.vim-clap
```
drop the update commit and I can merge
