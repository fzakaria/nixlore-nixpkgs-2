From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsh: fix nixUnstable completions
Date: Sat, 03 Jul 2021 19:58:22 +0000
Message-ID: <128649.c873462245@nixpkgs.nixlore.dev>
In-Reply-To: <128649@nixpkgs.nixlore.dev>
References: <128649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128649#issuecomment-873462245
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw as you seem to be using Nix Unstable completions as well, you may want to try out [NixOS/nix#4980](https://github.com/NixOS/nix/pull/4980) (basically support for completing `nix build -f . foo<tab>`).

I'll be glad to make a patch and see if I can get it working on my local machine. I am also currently using [nix-dram](https://github.com/nrdxp/nix-dram) so hopefully they don't conflict. Thanks for the tip!

Also, I just submitted a commit to implement your suggestion :+1:
