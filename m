From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sql-nvim: Set a default libsqlite3.so
Date: Sun, 31 Jan 2021 19:43:15 +0000
Message-ID: <111414.r579927233@nixpkgs.nixlore.dev>
In-Reply-To: <111414@nixpkgs.nixlore.dev>
References: <111414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111414#pullrequestreview-579927233
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

that fixes it for me. If you use this plugin for telescope/frecency, it would be nice to add sal-nvim as one of its buildinputs in vim-plugins/overrides.nix. Something I can also fix myself later.

Reviewed-by: teto <teto@users.noreply.github.com>
