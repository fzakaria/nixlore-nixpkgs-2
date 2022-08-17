From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nbclassic: fix build failure due to nodejs deps
Date: Wed, 17 Aug 2022 14:03:19 +0000
Message-ID: <186703.c1218054463@nixpkgs.nixlore.dev>
In-Reply-To: <186703@nixpkgs.nixlore.dev>
References: <186703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186703#issuecomment-1218054463
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 186703` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- manim

  3 packages failed to build:

- python39Packages.jupyterlab
- python39Packages.jupyterlab-lsp
- python39Packages.jupytext

  7 packages built:

- python310Packages.jupyterlab
- python310Packages.jupyterlab-lsp
- python310Packages.jupytext
- python310Packages.nbclassic
- python310Packages.notebook-shim
- python39Packages.nbclassic
- python39Packages.notebook-shim
