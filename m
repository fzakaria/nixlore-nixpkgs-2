From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.galaxyline-nvim: Switch to actively developed fork
Date: Mon, 31 Jan 2022 23:12:16 +0000
Message-ID: <157604.c1026303951@nixpkgs.nixlore.dev>
In-Reply-To: <157604@nixpkgs.nixlore.dev>
References: <157604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157604#issuecomment-1026303951
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer, FYI, I had the same issue with the update script changing the hash for `vim-colorschemes` without any update to the `rev` (and not update available in the source repo).

Edit: I created an issue for this, #157609.
