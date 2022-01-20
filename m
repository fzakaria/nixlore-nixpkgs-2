From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tailwindcss: 3.0.8 -> 3.0.15
Date: Thu, 20 Jan 2022 03:03:55 +0000
Message-ID: <155433.c1017073425@nixpkgs.nixlore.dev>
In-Reply-To: <155433@nixpkgs.nixlore.dev>
References: <155433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155433#issuecomment-1017073425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 155433` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- hyperspace-cli
- teleprompter
- timedoctor

  7 packages failed to build and already failed to build on hydra master:

- python310Packages.batchspawner: log was empty
- python310Packages.dockerspawner: log was empty
- python310Packages.jupyterhub: log was empty
- python310Packages.jupyterhub-ldapauthenticator: log was empty
- python310Packages.jupyterhub-systemdspawner: log was empty
- python310Packages.jupyterhub-tmpauthenticator: log was empty
- python310Packages.oauthenticator: log was empty

  5 packages failed to build and are new build failures:

- fast-cli: log was empty
- iosevka: log was empty
- reveal-md: log was empty
- vimPlugins.coc-prettier: log was empty
- vscode-with-extensions: log was empty

63 packages built:

- antora
- balanceofsatoshis
- bitwarden-cli
- castnow
- code-server
- commitlint
- concurrently
- create-cycle-app
- deltachat-desktop
- epgstation
- flexoptix-app
- gtop
- joplin
- lessc
- mastodon-bot
- odoo
- pm2
- postcss-cli
- pulp
- pyright
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.oauthenticator
- redoc-cli
- shepherd
- shout
- slack
- sloc
- styx
- teams
- thelounge
- triton
- vimPlugins.coc-clangd
- vimPlugins.coc-explorer
- vimPlugins.coc-git
- vimPlugins.coc-go
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-json
- vimPlugins.coc-metals
- vimPlugins.coc-pyright
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-stylelint
- vimPlugins.coc-tabnine
- vimPlugins.coc-tslint
- vimPlugins.coc-tsserver
- vimPlugins.coc-vetur
- vimPlugins.coc-yaml
- vscode
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb
- vscode-fhs
- vscodium
- vscodium-fhs
- wasm-text-gen
- whalebird
- yaml-language-server
- zx
