From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.bokeh: Build from source & enable tests
Date: Thu, 09 Feb 2023 03:35:30 +0000
Message-ID: <215406.c1423575333@nixpkgs.nixlore.dev>
In-Reply-To: <215406@nixpkgs.nixlore.dev>
References: <215406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215406#issuecomment-1423575333
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 215406` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python310Packages.dalle-mini
- python310Packages.optuna
- python310Packages.rl-coach

  16 packages failed to build:

- python310Packages.datashader
- python310Packages.holoviews
- python310Packages.hvplot
- python310Packages.livelossplot
- python310Packages.nbsmoke
- python310Packages.panel
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-transformers
- python310Packages.textacy
- python310Packages.wandb
- python311Packages.holoviews
- python311Packages.hvplot
- python311Packages.livelossplot
- python311Packages.nbsmoke
- python311Packages.panel

  2 packages built:

- python310Packages.bokeh
- python311Packages.bokeh
