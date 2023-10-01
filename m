From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: dashy
Date: Sun, 01 Oct 2023 10:40:43 +0000
Message-ID: <246137.c1742038499@nixpkgs.nixlore.dev>
In-Reply-To: <246137@nixpkgs.nixlore.dev>
References: <246137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246137#issuecomment-1742038499
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have one https://git.yori.cc/yorick/dotfiles/src/branch/master/pkgs/dashy.nix

It's a bit annoying because it likes to run `yarn build` at runtime when you change the config, even though I'm not sure it needs to. It also depends on nodejs 16, which is EOL
