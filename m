From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openapi-core: 0.14.2 -> 0.15.0
Date: Fri, 07 Oct 2022 10:03:58 +0000
Message-ID: <194236.c1271391453@nixpkgs.nixlore.dev>
In-Reply-To: <194236@nixpkgs.nixlore.dev>
References: <194236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194236#issuecomment-1271391453
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 194236` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- manim
- python310Packages.jupyterlab
- python310Packages.jupyterlab-git
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab_server
- python310Packages.jupytext
- python310Packages.mkdocs-jupyter
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab-lsp
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.mkdocs-jupyter

  2 packages built:

- python310Packages.openapi-core
- python39Packages.openapi-core

---

Same errors as with the `x86_64-linux` build :)
