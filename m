From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-reasonl: init at 2020-07-16
Date: Sat, 23 Oct 2021 18:50:46 +0000
Message-ID: <142682.c950196525@nixpkgs.nixlore.dev>
In-Reply-To: <142682@nixpkgs.nixlore.dev>
References: <142682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142682#issuecomment-950196525
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this needs to be added to `generated.nix` too

running `pkgs/misc/vim-plugins/update.py --add jordwalke/vim-reasonml` does the job and creates git commits for you
