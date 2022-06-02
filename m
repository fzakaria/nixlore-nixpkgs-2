From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter is incompatible with some of the treesitter grammars
Date: Thu, 02 Jun 2022 07:03:23 +0000
Message-ID: <147420.c1144514311@nixpkgs.nixlore.dev>
In-Reply-To: <147420@nixpkgs.nixlore.dev>
References: <147420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147420#issuecomment-1144514311
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another solution would be to use nvim-treesitter's [lockfile](https://github.com/nvim-treesitter/nvim-treesitter/blob/master/lockfile.json) to ensure that we are using the same versions of the grammar.
