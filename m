From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spyder: fix build
Date: Tue, 27 Apr 2021 16:22:07 +0000
Message-ID: <120884.c827738792@nixpkgs.nixlore.dev>
In-Reply-To: <120884@nixpkgs.nixlore.dev>
References: <120884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120884#issuecomment-827738792
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120884` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python39Packages.pyls-black
- python39Packages.pyls-isort
- python39Packages.pyls-mypy
- python39Packages.pyls-spyder
- python39Packages.python-language-server
- python39Packages.spyder

  8 packages built:

- python38Packages.pyls-black
- python38Packages.pyls-isort
- python38Packages.pyls-mypy
- python38Packages.pyls-spyder
- python38Packages.python-language-server
- spyder (python38Packages.spyder)
- python38Packages.textdistance
- python39Packages.textdistance
