From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.getDev
Date: Tue, 18 Apr 2023 17:00:10 +0000
Message-ID: <226724.c1513505995@nixpkgs.nixlore.dev>
In-Reply-To: <226724@nixpkgs.nixlore.dev>
References: <226724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226724#issuecomment-1513505995
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not easy to do with regex :/ probably would have to use treesitter.  we have https://github.com/nix-community/nixpkgs-lint for easy linting but it does not have editing
