From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.godbolt-nvim: init at 2022-12-17
Date: Wed, 21 Dec 2022 17:04:57 +0000
Message-ID: <207086.c1361678189@nixpkgs.nixlore.dev>
In-Reply-To: <207086@nixpkgs.nixlore.dev>
References: <207086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207086#issuecomment-1361678189
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a build error with vim-lsp, I opened https://github.com/prabirshrestha/vim-lsp/pull/1408 to fix this upstream

we can either wait for that pr or revert the vim-lsp update
