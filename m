From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tree-sitter: updates
Date: Thu, 10 Nov 2022 17:08:56 +0000
Message-ID: <200216.c1310615391@nixpkgs.nixlore.dev>
In-Reply-To: <200216@nixpkgs.nixlore.dev>
References: <200216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200216#issuecomment-1310615391
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`withAllGrammars` doesn't include derivations from `tree-sitter`, only the ones generated for nvim-treesitter
