From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.python-lsp-server: relax jedi dependency constraint
Date: Tue, 22 Aug 2023 19:47:18 +0000
Message-ID: <250824.c1688828323@nixpkgs.nixlore.dev>
In-Reply-To: <250824@nixpkgs.nixlore.dev>
References: <250824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250824#issuecomment-1688828323
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python310Packages.python-lsp-server python311Packages.python-lsp-server python310Packages.pyls-flake8 python311Packages.pyls-flake8 python310Packages.python-lsp-black python311Packages. python-lsp-black
