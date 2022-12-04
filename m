From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.pygls: 0.13.0 -> 1.0.0
Date: Sun, 04 Dec 2022 19:06:39 +0000
Message-ID: <204457.c1336493333@nixpkgs.nixlore.dev>
In-Reply-To: <204457@nixpkgs.nixlore.dev>
References: <204457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204457#issuecomment-1336493333
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 204457` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- cmake-language-server
- python310Packages.jedi-language-server
- python39Packages.jedi-language-server
- vimPlugins.YouCompleteMe
- vscode-extensions.ms-python.python
- ycmd

  6 packages built:

- python310Packages.lsprotocol
- python310Packages.nox
- python310Packages.pygls
- python39Packages.lsprotocol
- python39Packages.nox
- python39Packages.pygls
