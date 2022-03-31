From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: Fix shell completions
Date: Thu, 31 Mar 2022 02:08:24 +0000
Message-ID: <164723.c1083990511@nixpkgs.nixlore.dev>
In-Reply-To: <164723@nixpkgs.nixlore.dev>
References: <164723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164723#issuecomment-1083990511
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixing in what sense? There isn't anything wrong with shell completions rn afaict.

I install poetry with nix on Ubuntu. `share/zsh/vendor-completions/_poetry` is not working.

> Also, this file will get overwritten on the next poetry2nix bump, you should contribute any changes there.

I've realized that, so I closed this PR. :)
