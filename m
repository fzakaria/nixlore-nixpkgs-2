From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-jsonpath: init at 2020-06-16
Date: Wed, 04 May 2022 22:40:53 +0000
Message-ID: <171582.c1117999995@nixpkgs.nixlore.dev>
In-Reply-To: <171582@nixpkgs.nixlore.dev>
References: <171582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171582#issuecomment-1117999995
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah but of course... `vim-clap` is broken. Used my other PR to determine that as it's not caught by the update script as-is nor nixpkgs-review: https://github.com/NixOS/nixpkgs/pull/162815.
