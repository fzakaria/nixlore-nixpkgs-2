From: "ooliver1" <ooliver1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.0.274 -> 0.0.275
Date: Thu, 22 Jun 2023 23:21:17 +0000
Message-ID: <239234.c1603429866@nixpkgs.nixlore.dev>
In-Reply-To: <239234@nixpkgs.nixlore.dev>
References: <239234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239234#issuecomment-1603429866
X-GitHub-Login: ooliver1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, new to reviewing. Tested on my own Python codebase using Ruff, works as expected.

---

Result of `nixpkgs-review pr 239234` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- emacsPackages.lsp-bridge
- python310Packages.python-lsp-ruff
- python310Packages.python-lsp-ruff.dist
- python310Packages.ruff-lsp
- python310Packages.ruff-lsp.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.ruff-lsp
- python311Packages.ruff-lsp.dist
- ruff
