From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: add magma-nvim-goose, netman.nvim, mark-radar.nvim, intellitab.nvim
Date: Sun, 19 Mar 2023 19:02:39 +0000
Message-ID: <221633.c1475363177@nixpkgs.nixlore.dev>
In-Reply-To: <221633@nixpkgs.nixlore.dev>
References: <221633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221633#issuecomment-1475363177
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review pr 221633` shows that sg.nvim fails to build while it builds on master. Could you revert the change for that peculiar plugin or fix the issue please ?

Indeed a cargo checksum was outdated.
Now fixed !
