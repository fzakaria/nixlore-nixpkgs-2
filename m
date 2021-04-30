From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pgpy: 0.5.2 -> 0.5.4
Date: Fri, 30 Apr 2021 13:59:24 +0000
Message-ID: <121270.c830115328@nixpkgs.nixlore.dev>
In-Reply-To: <121270@nixpkgs.nixlore.dev>
References: <121270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121270#issuecomment-830115328
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121270` at 94f04817 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- python38Packages.pgpy
- python39Packages.pgpy
- sourcehut.buildsrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchPypi`.
Near pkgs/development/python-modules/pgpy/default.nix:3:3:
```
  |
3 | , fetchPypi, pytestCheckHook }:
  |   ^
```
--------

Result of `nixpkgs-review pr 121270` at 4888702d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- python38Packages.pgpy
- python39Packages.pgpy
- sourcehut.buildsrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
