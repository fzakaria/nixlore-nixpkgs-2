From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Emulators upgrades and refactors
Date: Wed, 16 Feb 2022 01:20:36 +0000
Message-ID: <160165.c1040992580@nixpkgs.nixlore.dev>
In-Reply-To: <160165@nixpkgs.nixlore.dev>
References: <160165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160165#issuecomment-1040992580
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't it better to create a `pkgs/applications/emulators/` category?

Good!

> 
> The top-level `pkgs/misc` should contain _less_ things I think. It's always possible to suggest a new tree under `applications` or `tools`. Even using `pkgs/applications/misc` or `pkgs/tools/misc` seems less indiscriminate than the top-level misc.

Indeed I think vim-plugins should live inside vim.
