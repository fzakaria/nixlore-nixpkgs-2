From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autopep8: replace toml with tomli
Date: Thu, 10 Nov 2022 20:43:55 +0000
Message-ID: <200578.c1310871075@nixpkgs.nixlore.dev>
In-Reply-To: <200578@nixpkgs.nixlore.dev>
References: <200578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200578#issuecomment-1310871075
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 200578` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- python310Packages.pyls-flake8
- python310Packages.pyls-isort
- python310Packages.pyls-spyder
- python310Packages.pylsp-mypy
- python310Packages.python-lsp-black
- python310Packages.python-lsp-server
- spyder (python310Packages.spyder)
- python39Packages.pyls-flake8
- python39Packages.pyls-isort
- python39Packages.pyls-spyder
- python39Packages.pylsp-mypy
- python39Packages.python-lsp-black
- python39Packages.python-lsp-server
- python39Packages.spyder

  6 packages built:

- cmake-format
- cmake-language-server
- python310Packages.autopep8
- python310Packages.django_silk
- python39Packages.autopep8
- python39Packages.django_silk
