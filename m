From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-parsers: init
Date: Wed, 17 May 2023 13:30:47 +0000
Message-ID: <232253.c1551405002@nixpkgs.nixlore.dev>
In-Reply-To: <232253@nixpkgs.nixlore.dev>
References: <232253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232253#issuecomment-1551405002
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to use a `lib.warn` on `nvim-treesitter-parsers`

I think that might run into issues with ofborg, saying it doesn't evaluate cleanly
