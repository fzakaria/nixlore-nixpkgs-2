From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: 20230408-112425-69ae8472 -> 20230712-072601-f4abf8fd
Date: Thu, 13 Jul 2023 10:06:09 +0000
Message-ID: <243212.c1633948383@nixpkgs.nixlore.dev>
In-Reply-To: <243212@nixpkgs.nixlore.dev>
References: <243212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243212#issuecomment-1633948383
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
1 package built:
wezterm

warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/m0c4cls11gcyhfm1d0k02zh8ndqgs9bp-wezterm-20230712-072601-f4abf8fd.drv^*'
$ /nix/store/bf6vm3ndlrqrv41mswkfyz4agl5q7ahc-nix-2.15.1/bin/nix-shell /Users/marcus/.cache/nixpkgs-review/pr-243212/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-243212]$ wezterm --version
wezterm 20230712-072601-f4abf8fd
```
