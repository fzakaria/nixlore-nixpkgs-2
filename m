From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.node2nix: backport patch to reduce derivation sizes
Date: Tue, 16 Nov 2021 19:53:30 +0000
Message-ID: <142319.c970627246@nixpkgs.nixlore.dev>
In-Reply-To: <142319@nixpkgs.nixlore.dev>
References: <142319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142319#issuecomment-970627246
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142319` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  21 packages marked as broken and skipped:

- bat-extras.prettybat
- fast-cli
- hyperspace-cli
- nixui
- odoo
- oni2
- python38Packages.batchspawner
- python38Packages.dockerspawner
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.oauthenticator
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.oauthenticator
- vimPlugins.coc-imselect

  1 package blacklisted:

- tests.writers

  3 packages failed to build:

- lumo
- spacegun
- teck-programmer

  106 packages built:

- antora
- balanceofsatoshis
- base16-builder
- bitwarden-cli
- botamusique
- castnow
- commitizen
- commitlint
- concurrently
- create-cycle-app
- cryptpad
- deltachat-desktop
- elmPackages.elm-analyse
- elmPackages.elm-coverage
- elmPackages.elm-doc-preview
- elmPackages.elm-live
- elmPackages.elm-upgrade
- elmPackages.elm-xref
- epgstation
- flood
- fx
- google-clasp
- gtop
- hueadm
- image_optim
- imapnotify
- iosevka
- joplin
- ldgallery
- lessc
- mastodon-bot
- matrix-appservice-irc
- matrix-appservice-slack
- mx-puppet-discord
- openmoji-black
- openmoji-color
- pm2
- postcss-cli
- prometheus
- pscid
- pulp
- purescript-psa
- pyright
- redoc-cli
- reveal-md
- shepherd
- shout
- sloc
- styx
- thelounge
- triton
- uchiwa
- vimPlugins.YouCompleteMe
- vimPlugins.coc-clangd
- vimPlugins.coc-cmake
- vimPlugins.coc-css
- vimPlugins.coc-diagnostic
- vimPlugins.coc-emmet
- vimPlugins.coc-eslint
- vimPlugins.coc-explorer
- vimPlugins.coc-git
- vimPlugins.coc-go
- vimPlugins.coc-highlight
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-jest
- vimPlugins.coc-json
- vimPlugins.coc-lists
- vimPlugins.coc-markdownlint
- vimPlugins.coc-metals
- vimPlugins.coc-pairs
- vimPlugins.coc-prettier
- vimPlugins.coc-pyright
- vimPlugins.coc-python
- vimPlugins.coc-r-lsp
- vimPlugins.coc-rls
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-smartf
- vimPlugins.coc-snippets
- vimPlugins.coc-solargraph
- vimPlugins.coc-stylelint
- vimPlugins.coc-tabnine
- vimPlugins.coc-texlab
- vimPlugins.coc-tslint
- vimPlugins.coc-tslint-plugin
- vimPlugins.coc-tsserver
- vimPlugins.coc-ultisnips
- vimPlugins.coc-vetur
- vimPlugins.coc-vimlsp
- vimPlugins.coc-vimtex
- vimPlugins.coc-wxml
- vimPlugins.coc-yaml
- vimPlugins.coc-yank
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.vadimcn.vscode-lldb
- wasm-strip
- wasm-text-gen
- wast-refmt
- webassemblyjs-cli
- webassemblyjs-repl
- whitebophir
- wring
- yaml-language-server
- ycmd
- zerobin
- zx
