From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use lua 5.1 (again) with neovim on aarch64
Date: Wed, 07 Jul 2021 14:46:48 +0000
Message-ID: <129543.c875667275@nixpkgs.nixlore.dev>
In-Reply-To: <129543@nixpkgs.nixlore.dev>
References: <129543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129543#issuecomment-875667275
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For testing:
```sh
nix run -f 'https://github.com/rvolosatovs/nixpkgs/archive/fix/neovim-lua-aarch64.tar.gz' neovim -c nvim
```
