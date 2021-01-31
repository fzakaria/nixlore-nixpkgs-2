From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sql-nvim: Set a default libsqlite3.so
Date: Sun, 31 Jan 2021 20:21:30 +0000
Message-ID: <111414.c770444333@nixpkgs.nixlore.dev>
In-Reply-To: <111414@nixpkgs.nixlore.dev>
References: <111414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111414#issuecomment-770444333
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> that fixes it for me. If you use this plugin for telescope/frecency, it would be nice to add sal-nvim as one of its buildinputs in vim-plugins/overrides.nix. Something I can also fix myself later.

do you mean `dependecies` instead of `buildInputs`?
