From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-org-nvim: renaming of tree-sitter-org-nvim
Date: Tue, 01 Feb 2022 18:16:42 +0000
Message-ID: <156911.c1027146056@nixpkgs.nixlore.dev>
In-Reply-To: <156911@nixpkgs.nixlore.dev>
References: <156911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156911#issuecomment-1027146056
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review says difftastic-0.12.0 doesn't build but it's due to tree-sitter-haskell. This may break the build for those who've started using this grammar since last week but sooner we rename it the better. Sorry.
